# ReciboPro

Micro-SaaS de faturamento e emissão de recibos para freelancers e pequenas empresas.

## Stack

- Next.js 16 (App Router) + TypeScript
- Tailwind CSS 4 + tema dark/light
- **Nhost** (Auth + PostgreSQL + Hasura GraphQL)
- `@react-pdf/renderer` (PDF)
- Resend (e-mail)

## Como executar (não existe `index.html`)

Pasta: `E:\Users\Carlos-NTI\Desktop\SAAS-Recibo`

```powershell
.\iniciar.ps1
```

Ou: `npm run dev` → **http://localhost:3000**

## Setup Nhost

1. Crie um projeto em [nhost.io](https://nhost.io).
2. Em **Database → SQL Editor**, rode `nhost/migrations/001_initial.sql` (marque **Track this**).
3. Configure permissões do role `user` conforme `nhost/PERMISSIONS.md`.
4. Em Project Settings, copie:
   - Subdomain → `NEXT_PUBLIC_NHOST_SUBDOMAIN`
   - Region → `NEXT_PUBLIC_NHOST_REGION`
   - Admin Secret → `NHOST_ADMIN_SECRET`
5. Preencha `.env.local` (veja `.env.example`).
6. Reinicie `npm run dev`.

## O que já está no MVP

- Landing + auth (Nhost)
- Onboarding, clientes, faturas + itens
- Página pública `/i/[token]` (via admin secret no servidor)
- PDF + envio por e-mail (Resend)
- Dark/Light, exclusão de conta, Termos/Privacidade

## Próximas etapas

- Stripe Billing + Stripe Connect
