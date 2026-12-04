Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364158;
	b=su/ktQPReSnur8M4uT8JTppbx2ZotEYPEAqyVQAro1t8TgR+W43dWi0IyPT6Xduef2OJ
	 SnQgqaDSdIIWs3TRFYJ1FM3kjp/w2RW0WHL4djLcBgBHHTCCxnQWZyjHRNWYt2riotymo
	 WvAJyiqNU2scDX2sqxpmfrejYfYwJqGNGk5lXQTBX7sk/y2gSBzZmUVj+9+Zq88wtQvQU
	 YxoiRGQhWHt3RxDsKhAScdshb609XD8REaaOihXuc4YeKgsNsaxgma6BJ3nRNUiczR3gD
	 VQ+PAtb74w8MsxHBA7DxIwHa3v9p8sq3MqbtiX8V4xp4WQaxC1DPAsutHsafLzjossw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
	b=pWGy4FX/u0VIeLCVbFHCY0ocqHjiMuOYBJNqcEQfAcwwfrQ4E4dnPbdAuRfANT4Tjeuw
	 B2g9NcY3W2LxKA1VOcr82N70qbdj4jq7RF4H8chIVe37asXy+FRkzg66Ydemx6ZAFbYnf
	 7QXqlSt9npyk3MHHqp1aKaboK9k7S6xgtN73evOhyTCt+bLkqYjGqzW+RoEj6Ozszm0SH
	 dDGAG9m255x3FbDCq7vci2MRtBbpw6zmyane5+bgG9E7qpk1QsRk3Zs+OZoQpef9+pqJa
	 TskxmBgvaUPdyi7kETS6QsqwNmQFEos0EoHJ0ILORkwa7OeWldr18mY+3ek0PHcS6XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oSQt0/Vk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAD1606A332
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAD1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSQt0/Vk
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4f4095a7aso5112947b3.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364157; cv=none;
        d=google.com; s=arc-20260327;
        b=LWxehvNTpPY/mHYrrEcx/kch7kUtGGa8NlhGBriHiH7mLMK7DcsEHo+5TAPrTETkEv
         56UwHiUJHDfZK5la2PMFAwOjNpw1zKEAfFUTbFMHkjQvjtTKSjhyuBXA0Sun5csPyujE
         +62dE3VLmEyBgYDy7n4P3cf8gqoIYMj+ZXTuKGvFSCc6zjWEBVbvEWJWfi2qzotgE2ZE
         NP4DPAWPeAYJl4HBZ5Y85rV2joGIdlkYjjJXlNyjlgWSmE2BkUqN+oec36QYqFd07iCc
         LiXh7Gt3dKNmfk54+LX4J+CMQgNb36mkB0P5P5PoaFPIkdpMxQU2u5Zfwc6s3kxoiDzx
         PZfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=Z16Gbt2Tl+sFDTIwpnHcHdHITbhG6sGNqm1Y6zUBiEASOXknlIWhR9Y9mAgjB8nkOW
         PXNpNAlmEfwnvOGtBt5cLpyVVm+qi8nrsnJZMnvYVoD/UonTCzPOtvqnBUnjC1iOQEUx
         kLHjVGF7B0+/a+K1WqCE13bNTkwLNj+4Fu7TG6bfh9V3ZfC2eg+OIH3gby2qGgWqIvY+
         NsmCrnjBcob5KDtPIucOOtlT/WvqsiUfN/Ms4gqI6bYFeGQgt8+Jcvq2Mzwtcx7oMBmz
         QxobagNe44uPy8IFNuqZ2LHJwBXf7eE7bYZjGK7mXnnnvKOTFyUAXOmYIJj7NVDEKXer
         hJLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364157; x=1796968957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=oSQt0/Vk/U5mX4n0adgX2hXOGqwQ9xKd497ToBbZ9/14s/rTbBpTd+unC14fCnYtTF
         Lr+KCDuavAUqOvVX/rAZCnJrzxJo331nNTa5TYvOCJ8c3MTKgQ/7wE7J67ipNRJxdpqf
         CLQhC9+/GvqBDrMjz8yswiz9f8Zxd5BAiCR/A5nRi3HVvdqvNl2wexyO0mfrCuSfUV7x
         OVUdQNEqYd+8rKqxtBmyvuSpzl4qO/gY1+fDM64wPQLWLZeCtXo2OIVVXyCo4GXTTH/W
         nasiPQ84MWx/sWnP5CjEzEFlZYT0X0ZMk/WqMFHIXfIM9HIxwsElUzeN9E60FAHrZ/B9
         3U/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364157; x=1796968957;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rD1pQOwww4EO11HcP9+MrUjO4a4UGutj2zkVBuqCkM=;
        b=nD7KpbGswD6Rpj915U9vLLJhzpA594LjEznUGahb5j5I0heJlKG3XRELsRhMfNZc/t
         2GMJKqEQLopfgnBBkb8dBQGrI+yA6BUMlmAWb9yIHH4mOyBZHNlHCbgxjbsk85zAtV6A
         MOQ4i2v4wC2UdfchNLnXz2yZuMcuTGt216+FcTJB4rDKJrMHHHdiaabl+PBREd466Nip
         KzwR9UaqM7CrGemV/LQR6dz4nGqDk0/X9OwluPa3z6rX6BKDAGUeTvXOVqpj6pylP/9u
         XLOmY/gSTXNjc9E1T4LatlawBa182fu7FnsbLJwTT5tpfkI6hud5QL9JbH2+cJbHGDXV
         z2OA==
X-Gm-Message-State: AB4q+uHyJq0dv8JyUl6nUkwI/vnAJjKC/MXlIdjVuJH3L51/QOKM5PiR
	GiwZCu3RIZtlSiNarP3NKLG1xAtwK6Hlvx9iOO0RURGMMAEcnCm1uhFqHNZ5CsfRV9UMPhbMWJu
	atX8ws6aweOtFP0YaTmGAJpzP4ntu3Do=
X-Gm-Gg: AZFdTZfIDltagX7JPO2wZ5Lhw0hqHNA2TLRrYxAEL+iYSWSJWTB9PxT97RmOkUYauCU
	YZK4l/Md7x0FsV37SuTIqz9KgI/jNEnWn/RlvTk6VAYUscpfjQnWOYgXvk00WqZqrEE5q1hhTfO
	yAActTLLxY5gwzlcZBPLZn3N6VhJIaFW7N6gL4BY19hBCC6ub5iUJbkEJzsqO4Qb9J7a+FlIwK0
	eIQpWUXlPZGnDFi5fqFD2ZBkBcBmiSYsTZcV/JUm+P0DlYdeVJYkeVV4bfxeiCt5Wtf17bxfhh0
	qVlo61MO41E91Iuf/RxQqTEacDsPtVuw7mJi3DOAzsi4w+XkT/E+l5gDx/+yYsWuOleZBUsP8tN
	Fw/SxD3BBKAifHtXqZJWZ5NXhPm2o8BTnbw==
X-Received: by 2002:a05:690c:6605:b0:8b4:b5e4:e7a4 with SMTP id
 00721157ae682-8b660d46536mr7795767b3.21.1796364157141; Thu, 03 Dec 2026
 22:02:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:36 -0800
X-Gm-Features: Aa3M54pNLsD36Q2NTk6EY_P9bGxqruNbarNkjp4Ws8X5ORkMoounABJSKi5Zur0
Message-ID: <CA+gYdc3Ecd_KMyrBk2i_2NMhvpSi4Vh+e4W9h43SCcTA+E5qHw@mail.gmail.com>
Subject: [PATCH v5 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 4fabb38b0427..7d181cf1149a 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -18,6 +18,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -869,6 +880,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	if (!ACPI_HANDLE(&pci->dev) ||
 	    acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
 	    !wov)
-- 
2.56.1
