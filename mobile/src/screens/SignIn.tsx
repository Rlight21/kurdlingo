import { useState } from 'react';
import {
  KeyboardAvoidingView,
  Platform,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
  type TextInputProps,
} from 'react-native';
import { supabase } from '../supabase';
import { colors, shadow } from '../theme';
import { Bird, PrimaryButton } from '../ui';

// Labels from the SwiftUI AuthView.
const TABS = { login: 'Têketin', register: 'Qeydkirin' } as const;
type Tab = keyof typeof TABS;

export function SignIn() {
  const [tab, setTab] = useState<Tab>('login');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  async function submit() {
    setError(null);
    setNotice(null);
    if (tab === 'register' && password !== confirm) {
      setError('Passwords do not match.');
      return;
    }
    setBusy(true);
    const creds = { email: email.trim(), password };
    const { data, error } =
      tab === 'login'
        ? await supabase.auth.signInWithPassword(creds)
        : await supabase.auth.signUp(creds);
    setBusy(false);
    if (error) setError(error.message);
    else if (tab === 'register' && !data.session)
      setNotice('Check your email to confirm your account, then sign in.');
  }

  return (
    <KeyboardAvoidingView
      style={styles.screen}
      behavior={Platform.OS === 'ios' ? 'padding' : undefined}
    >
      <ScrollView contentContainerStyle={styles.inner} keyboardShouldPersistTaps="handled">
        <View style={styles.logo}>
          <Bird size={64} color={colors.primary} />
          <Text style={styles.wordmark}>KURDLINGO</Text>
        </View>

        <View style={styles.segment}>
          {(Object.keys(TABS) as Tab[]).map((t) => (
            <Pressable
              key={t}
              onPress={() => {
                setTab(t);
                setError(null);
                setNotice(null);
              }}
              style={[styles.segmentItem, tab === t && styles.segmentActive]}
            >
              <Text style={[styles.segmentText, tab === t && styles.segmentTextActive]}>
                {TABS[t]}
              </Text>
            </Pressable>
          ))}
        </View>

        <Field
          label="E-name"
          value={email}
          onChangeText={setEmail}
          autoCapitalize="none"
          autoCorrect={false}
          autoComplete="email"
          keyboardType="email-address"
        />
        <Field
          label="Şîfre"
          value={password}
          onChangeText={setPassword}
          secureTextEntry
          autoComplete={tab === 'login' ? 'current-password' : 'new-password'}
          onSubmitEditing={tab === 'login' ? submit : undefined}
        />
        {tab === 'register' && (
          <Field
            label="Şîfreyê Dubare Bike"
            value={confirm}
            onChangeText={setConfirm}
            secureTextEntry
            autoComplete="new-password"
            onSubmitEditing={submit}
          />
        )}

        {error && <Text style={styles.error}>{error}</Text>}
        {notice && <Text style={styles.notice}>{notice}</Text>}

        <PrimaryButton
          title={TABS[tab]}
          onPress={submit}
          loading={busy}
          disabled={!email || password.length < 6}
          style={{ marginTop: 8 }}
        />
      </ScrollView>
    </KeyboardAvoidingView>
  );
}

function Field(props: TextInputProps & { label: string }) {
  const [focused, setFocused] = useState(false);
  const { label, ...input } = props;
  return (
    <View style={{ gap: 6 }}>
      <Text style={styles.label}>{label}</Text>
      <TextInput
        {...input}
        placeholder={label}
        placeholderTextColor="rgba(60,60,60,0.35)"
        onFocus={() => setFocused(true)}
        onBlur={() => setFocused(false)}
        style={[
          styles.input,
          focused ? { borderColor: colors.primary, borderWidth: 2 } : null,
        ]}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.background },
  inner: {
    padding: 20,
    paddingTop: 72,
    gap: 16,
    width: '100%',
    maxWidth: 440,
    alignSelf: 'center',
  },
  logo: { alignItems: 'center', gap: 8, marginBottom: 8 },
  wordmark: { fontSize: 28, fontWeight: '900', color: colors.text, letterSpacing: 1 },
  segment: {
    flexDirection: 'row',
    backgroundColor: 'rgba(118,118,128,0.12)',
    borderRadius: 9,
    padding: 2,
    marginBottom: 8,
  },
  segmentItem: { flex: 1, paddingVertical: 7, borderRadius: 7, alignItems: 'center' },
  segmentActive: { backgroundColor: colors.white, ...shadow('#000', 4, 1, 0.12) },
  segmentText: { fontSize: 14, color: colors.text },
  segmentTextActive: { fontWeight: '600' },
  label: { fontSize: 12, fontWeight: '600', color: colors.text },
  input: {
    backgroundColor: colors.white,
    borderRadius: 12,
    borderWidth: 1,
    borderColor: colors.hairline,
    padding: 14,
    fontSize: 16,
    color: colors.text,
  },
  error: { color: colors.red, fontSize: 13, textAlign: 'center' },
  notice: { color: colors.text, fontSize: 13, textAlign: 'center' },
});
