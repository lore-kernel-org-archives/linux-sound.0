Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852213;
	b=bXIWg4e8xVlKfTP73ez89RC7p55gksfueX9rd5UJel3lVL7Y48S1ecCkEvh4QAaC5c+g
	 fGN5Qj2mCNpk1Hdi0KP1+kJMESr7ageiP2JqsOycZ3iTpE3p/mt8JK+faTv6xPX6V19V0
	 YOYbAvOB35vly7f9tS5rdZLY43Xd1ZrHGQhOoRgpeGtMvuDM/5iw4p5OOh9CFiUViXXzK
	 QyjqS+WyXTxX++KS2dPfNsR+i3QNjYyBsIxxCyZw9TZxofvVva1h7xzhvPDvs7JhfxN0V
	 RGg1Btd1r97Sy7gid6cEj++j3+0i6voK0G1c9xubhFpaNUp06zlT5dajHMYAIajiNPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=6nq3K4LN3lS39mZZJKuKmX+MIsHD0TeznPk+SwMhsnU=;
	b=A753+dVHGAZDcbgL6M/a2rNBUPXqO3KEnXYno0WSM1ER9xWRgdZybmJHY04DUoVs0WkX
	 xtLtLBGXmf55bpY8/cvBPCsJYlrTIPXRxVYDpwAAMKmBR44ZwGJD3EAD84hVLl7/B2PQH
	 AfGEt8p7/wVqa/I5JbuLbuqXEDv/DXeVImAA0KE0EphnCy7Lymr0LVtHrrY2WU2xGKFA4
	 R5Gvx//uNKpNwIB8wu+lJPRettBXyXfjCOTp7LVDS2SZ0IxGnVI/LIr0GmnSjDlP0MK7o
	 Hu9aF492Kc2Z5+OZkOi737lD+jpE8mPrr8V0tcwFc4Z4yqCSw1Ce2/QeHbsrV+LuWWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDrYdfcB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4266A606A335
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 11:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4266A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDrYdfcB
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so4421454a12.2
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 03:23:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852212; cv=none;
        d=google.com; s=arc-20260327;
        b=nQhMHcMH5vnDQDYMfQnSk7Ked/URWZMqZjJ47Xqupgf+S2WG7VbDUSLijUXEg0/QG8
         ZeznIH5ebO9qsKjFJWXl3e3c+mZ3Z356H57VDC1q133QYsIjL3zm0LiDTIrZm226jUF4
         6rywB/2bzw5gWOzl0ohb9CmKM2zqFW5fbPwMuoOebCO9pyDSNXl4YE2wgmuJ5x/NwvZw
         5KDBVIyZ7E9KU7HALNNgKb4MFGW7Cd8upt/nz6kT4KJXMusjI9Nu+8LyV/9t4rCi1zun
         gM4bA2GRO880RI6/F8Ojp/SXG0lGWtkGn7ruBihT6D4MfQliGhygfO6olukljvF1c41b
         GaIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=6nq3K4LN3lS39mZZJKuKmX+MIsHD0TeznPk+SwMhsnU=;
        fh=US9SxrPmjzkJHyM9Ay2Ws9c572uP8Zy0oZS3z2oizjc=;
        b=dvt+WLSeJwJ6qMUDNbGEu9LUv1dtT9yMjQ+mQSvICe4gdxZZJbxAx837Fh0agh+vxM
         6Awbb0XmldxdBkpN75cmIVboCRyR6Jgz7CU+8dsEb7K63xPBVuqiG2Dz/yavxN0S2o4N
         f3OV99y95HbPhvNfEWu+eqdFwl6hFdTrfKWplD2bbB9G1ryc58+lw9c0QrY8eq+OBDzM
         KsMw1Wjxy6KfgfuAWovtmhZznQ0iKsGXcBALo5dMdpjDGKV/7Hq4rqlUDWt0gp1UaU4a
         I4IwLwkw7uPIK6r+QTV4hsH7Zk1A/yrGF0oZslbziTbuoOR+qOyVH3i4IxE8cxId7qEv
         TyXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852211; x=1798457011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nq3K4LN3lS39mZZJKuKmX+MIsHD0TeznPk+SwMhsnU=;
        b=XDrYdfcBxvLO3M8AGk5jYQjl7Piuo4jvJV3ng1jpKbtHgEMqXgnT3zQCgSktqeoOCR
         RE3/mqqtEhNJ66B7LGdzvy/bd5ylW33oeUK24UDbWNYglaMQV0Sp+b8hnhBzYvxtA3ti
         gdzFGpL6hlhICnQ3oypL0ZX33MfnPLnU87eziiyqqc30wn7SqSgXM5LvLY1VnMQz754w
         uouYyRYGYowoRQsjg9cN+7UZQxLqSXWkfmJGnapDeeSktMZzEGZ2LLM/BMNXl0GIjL7a
         tenuspKAeUe1fYDpAE9z1q/spbd67VfP23X2FAZc23sBAJVRyi0ADQWUt3wiy3wRe3gY
         CgtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852211; x=1798457011;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6nq3K4LN3lS39mZZJKuKmX+MIsHD0TeznPk+SwMhsnU=;
        b=ryJFhpB+trO7h60hzcDHSNWaHN+4zt2RVz5oZjKZMno2D3fw5uScQOp+CSEHJzhPC/
         OddCL0KIpSpuPstTRPNejDen7GcmA7yrn+rFlfpIrrBiPVL9boX6ltxgSmF4wvFOzMO1
         oqBY4u2uw8yBsqs2+2M+T5nmAT7Hl+uAVdVRhK7ARM/UvU/rd8clC8TRXf7OW74ejePO
         1t9GR67m/TT/wobDrbDB7WTzj3NgNZ3+IqFu5IMVEmo01R2p0T+dpw29gTM0uqZV4BgM
         E3yA9UJBePhWEHyNR8GPinEgC4FDBI4SXYYgTmOEYtxlXPScRA9SSLT2DgkXzR7BSC5E
         9Pdg==
X-Gm-Message-State: AB4q+uH8CJXWa0gDGWLfb0hk/azBF7uKDBrSxjaSpIX7u6K5X1cfMPw2
	boHW9rq6TTQJdc4XS8FFtvJY8gkloFChs3T7KU5Z+RbaXm0G0d0fMLzSapngVV8I5B07Kk9yrfX
	YjIiFU08C+0yFQAqJ953DeOTZMScAWYxSjTzF
X-Gm-Gg: AZFdTZfBRC/abjVp4qu0C2Ic4+SB36kGOfgLWC+U9xicGO7dd0brwYfDlddll25hY2C
	yhDXg0zWRczhZURLO11/kneLcd8RfJH9fpAjCecrtZmFYDO8vJv5N1GHBFTcHUA+PNMM8O3sTmT
	OrE5yxczPtPiChOiefKxMKP6SIGYpGBseBxiwbpYEc/VuuV4nSg0kox6V1PBRML12g8jxKgrEd0
	8GYe9ZrgOQhyAtfjS/Zgp0X0zwI6Ix017rG39cPifCk6XEs9jcy+qhaiLPVETKYDSKD7Vy0pwKo
	HAYy7gi5FdzZED1/7PWsoITZTd+nfdjFOcjacY1ITvfQ2+/EqRVl1UPHkg1PPBn9F7IUciheSy+
	Uxdeqzd3tCMojPD69XmZH2M9lrG4jdkUxgO+UCyyzQ6NLbKFSKzcF9WlUiiLRtwHt5Oe2wBF4bR
	kD
X-Received: by 2002:a17:907:94c9:b0:c56:bff3:7741 with SMTP id
 a640c23a62f3a-c599c7176fcmr376065166b.44.1797852211223; Mon, 21 Dec 2026
 03:23:31 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 06:23:30 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 06:20:20 -0500
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: suoyu <suoyusuoyu223@gmail.com>
Date: Mon, 21 Dec 2026 06:23:30 -0500
X-Gm-Features: Aa3M54rZPgJJUxrDTTMxNWMlG9jD1R9qE4w8pStBRWFCcrZDx1PxcY8FkqdnBMo
Message-ID: <CADSKtn8E7zJ46=T4OJsShW4XQ32LeSKgN2s11jx=an6neXgnJg@mail.gmail.com>
Subject: [PATCH v2] ASoC: amd: yc: Enable the internal mic on MSI Cyborg A15 C1WE
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	=?UTF-8?B?QnXEn3JhaGFuIFTDvHJr?= <bugrahanturk55@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: suoyu <suoyusuoyu223@gmail.com>

On the MSI Cyborg A15 C1WE, the ACP machine, PDM DMA and DMIC codec
devices are present, but the machine driver does not bind. As a result,
ALSA exposes no capture device for the internal microphone.

Add a DMI entry to select acp6x_card when firmware detection does not
enable the DMIC. Match the board vendor, MS-15TK board name and full
product name exactly to limit the override to this model.

The reporter suggested a DMI quirk and tested the same three exact
matches in the v7.3.9 machine driver on Fedora. The acp6x capture
device appeared and recorded speech with the headset unplugged.
Capture gain remains low and is outside the scope of this change.

OpenAI Codex assisted with the DMI entry, commit message, build and
mock probe tests.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222422
Tested-by: Bu=C4=9Frahan T=C3=BCrk <bugrahanturk55@gmail.com>
Signed-off-by: suoyu <suoyusuoyu223@gmail.com>
---
Changes in v2:
- Resend the patch with intact whitespace and line endings. The previous
  message was mangled by the mail client. No code changes.

 sound/soc/amd/yc/acp6x-mach.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6..55ed6cf 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -613,6 +613,14 @@ static const struct dmi_system_id yc_acp_quirk_table[]=
 =3D {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Crosshair A18 HX A8WGKG"),
 		}
 	},
+	{
+		.driver_data =3D &acp6x_card,
+		.matches =3D {
+			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd.")=
,
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "MS-15TK"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Cyborg A15 C1WE"),
+		}
+	},
 	{
 		.driver_data =3D &acp6x_card,
 		.matches =3D {
--=20
2.50.1.windows.1
