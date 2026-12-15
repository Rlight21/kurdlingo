import { useState } from 'react';
import {
  ActivityIndicator,
  KeyboardAvoidingView,
  Platform,
  Pressable,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { supabase } from '../supabase';
import { colors } from '../theme';
import { PrimaryButton } from '../ui';

export function SignIn() {
  const [mode, setMode] = useState<'signIn' | 'signUp'>('signIn');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState<string | null>(null);

  async function submit() {
    setBusy(true);
    setMessage(null);
    const creds = { email: email.trim(), password };
    const { data, error } =
      mode === 'signIn'
        ? await supabase.auth.signInWithPassword(creds)
        : await supabase.auth.signUp(creds);
    setBusy(false);
    if (error) setMessage(error.message);
    else if (mode === 'signUp' && !data.session)
      setMessage('Check your email to confirm your account, then sign in.');
  }

  return (
    <KeyboardAvoidingView
      style={styles.screen}
      behavior={Platform.OS === 'ios' ? 'padding' : undefined}
    >
      <View style={styles.inner}>
        <Text style={styles.logo}>Kurdlingo</Text>
        <Text style={styles.tagline}>Fêrî Kurmancî bibe</Text>

        <TextInput
          style={styles.input}
          placeholder="Email"
          autoCapitalize="none"
          autoComplete="email"
          keyboardType="email-address"
          value={email}
          onChangeText={setEmail}
        />
        <TextInput
          style={styles.input}
          placeholder="Password"
          secureTextEntry
          autoComplete={mode === 'signIn' ? 'current-password' : 'new-password'}
          value={password}
          onChangeText={setPassword}
          onSubmitEditing={submit}
        />

        {message && <Text style={styles.message}>{message}</Text>}

        {busy ? (
          <ActivityIndicator color={colors.primary} style={{ marginVertical: 15 }} />
        ) : (
          <PrimaryButton
            title={mode === 'signIn' ? 'Sign in' : 'Create account'}
            onPress={submit}
            disabled={!email || password.length < 6}
          />
        )}

        <Pressable onPress={() => setMode(mode === 'signIn' ? 'signUp' : 'signIn')}>
          <Text style={styles.switch}>
            {mode === 'signIn' ? 'New here? Create an account' : 'Have an account? Sign in'}
          </Text>
        </Pressable>
      </View>
    </KeyboardAvoidingView>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.background, justifyContent: 'center' },
  inner: { padding: 28, gap: 12, width: '100%', maxWidth: 420, alignSelf: 'center' },
  logo: { fontSize: 40, fontWeight: '800', color: colors.primary, textAlign: 'center' },
  tagline: { fontSize: 16, color: colors.muted, textAlign: 'center', marginBottom: 24 },
  input: {
    backgroundColor: colors.card,
    borderWidth: 1.5,
    borderColor: colors.border,
    borderRadius: 12,
    paddingHorizontal: 14,
    paddingVertical: 13,
    fontSize: 16,
    color: colors.text,
  },
  message: { color: colors.text, textAlign: 'center' },
  switch: { color: colors.primaryDark, textAlign: 'center', marginTop: 8, fontWeight: '600' },
});
