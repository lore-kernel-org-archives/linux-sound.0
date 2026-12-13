Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138245;
	b=xzJbDFJTpyRmgGquwNo9qf6Fov0fJOyJUyh6+q70M53843hoejD1YxWgOjhVuJl/A2px
	 AnWhKcSjj27fjphu98GVxpVq94IWR5hYU4GpCeYSW98rxvJAhSzHex9drU2oFggkD5cDy
	 LWt2pZ/2voMVjFxcijrtwhbkS3ze8OnVLbIczC4C8GjFDbtg/csvSr6LU4XLbrMYh2+dh
	 M+spDHE8LDy26d8FWX4yKRG9CfyA4MdNZvtSIQ5fqL3/7ja/KXJWp8p0J9bEsUBRSPyOz
	 RcFSavFYMkWwU/Nquj9phUhP5vtSdi2ESN6x8qP8WwsGlbpBnbu3kpeUPmsiZacacUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
	b=cjsxEqDyUs4b3p8KAGOhmnT44IFaZx7lKA3rTLd+RzGfqbA4PZl1R5w6yGQtbEgALG2n
	 C1XQhg5Gt6kx3pXz++tyVdowDxXdzeUfETGmMZc62qRy7aJFhIg8keim6duj3ErWo6RQL
	 XG3IZcHUSgdA+9wt6BruDfi//wg2lGc41YTVN3Tu6rreMdhFn4ogtr9cTk3TtstZZD/kV
	 T4XcZrwyq0AAXVUfKnuNJReo88rx1sNfDGzkjoZxBw1hkdmBAXMdWNmyKisj9pMpxE1qu
	 eY3CRrHh3YhMhhuMZuU4JsMNp356MZVSog8JXjVYQyJGLw/lIcysBTQkb1FGd9QlAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BskAXyF3;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5463B606A33A
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5463B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BskAXyF3
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b47eede22so1434747eaf.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138244; x=1797743044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=BskAXyF3ypKWHnV6IRsEzEy2W/ibW46Jap+ONq8nxFJSKTG4DGorwkVWitb3DYvJ/z
         svU6SFbzJPyxw5WozvEPe6MaFbv0gmy0cpT1jf4IFJyVnOzvNoTZF9v2WGfP0ScgMW0t
         6LmUjkEs7r/34y8nAtdaFVJnoKZHpl16qjY05ZzfR1dw3vytJQJijIPX00FikdzYBOem
         6ocZah6CStJMjr/zLyLDqbfqBaMUS5uk6IitTQ+L9sHCHHsTNqS8/RFHOuUZBGOLbpuy
         pi/lz2R6XrLCHo0DKnPg/1ejPBMFIQ26TnADxIk6US71MJoF2pPVJcATBQNgR1tl3KIm
         3Qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138244; x=1797743044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=LxDlHgCjdQSd1dlhNpWhr8j+lUJs7aypnTqd44KpcWE8C3B8C39ZlOy5TSbwJU3xWS
         kcnCxyZi0UKJJD16glQpB/CTmi1Imx0F4d2BwHDmidK10dfSsqge4M1oIpshUZAetytr
         6eJ/pH26XtTQylso7IHo5xlNbkbTf12xp+1l5bNdl5wfWfE5qm3XmzNZ6Z0iM5e0q0Uc
         WeNP9caXzRCSNAWSlMB/Rh1QeIFxp36L5JmBj3qWBQCGBAHNmnk6ePQagnUV3XhT3c07
         RPrct8MtowBHbAlNWkieOz+DpiQs1sQ4zv6EAUguYd1Qs2VXkCGpbdzqKK3NxZcZhfGe
         2XSQ==
X-Forwarded-Encrypted: i=1; AL+hErGIaL2xvCyptDj6rlusyp3ZEXAqPcRfP/awEiGV8MD550SIAagqMmA5jTRqG4fRRyroPpghqcPIQBCG1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8g+K3Es5CTIsii+cBT05vjyIv0DDLU916MHvoWSB/WYvYN7NSY
	QU+qsBMWNnocQ6dJorOWR34Be3ANNsZ9HUM6aWGNMOyCtKa41bfLu+0p
X-Gm-Gg: AZFdTZcwKdP3fsqIsi8aEbuCJj8p59OjlzIC58kBSGC5E1RgajSifEqZzWJ3/MyeND4
	PPgyQ89qRuGu9PZwTezSqv5VrajlzLVnCWWxtW1LP4y2pFm1HTJY4vB6PEi0ZeOi4rOXqb0ioYR
	nmpNeK1xBeMuZTMFrJE0SGVQio1V51KDxLSFufIdmznElI6OR7d4l/+JqklhuJi3y/QIIlWQQe5
	lUnWBy4JkPYYbJzYAsYnloU43j7iDVO8pwxGGOu9k9LbwWcOTBsAOXVKMbe6OewlFLReqUdwzO6
	pR5KgtY1hfXrB++WpVEAioYc1iX4Rw0f1DSXNLGjuFMML5lL+9DQu/RAehQmuz/X896qHY6Upom
	7yLeS00KYIrpczzK3CqMoCIBGLFFTE2utibjMmEX+ur8S2Ld79S8oOxW1CFBWwEe1kL4yi+bJSa
	pIfvecW7DuzEyJUcGcFYMlcgNGZFRuIK1yeVAyTg7WVguj2s3K0GM/hqts2AiCR/htIps6R5kyN
	zBWbPKZmhRWOaGJNZY+POdfQRdeQPWvxyUCS/YAhlYwdeQxVRZyvJ4EKOO6c9A3Jdr+TaQB2X8n
	LZjmGmSvQl2Lz2E6Si9t4IQFqXE8fN/kFaW2TtCfV5fO2g==
X-Received: by 2002:a4a:e905:0:b0:719:1ad8:a352 with SMTP id 006d021491bc7-71c62363576mr2574084eaf.27.1797138244208;
        Sat, 12 Dec 2026 21:04:04 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:03 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 04/22] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Sat, 12 Dec 2026 23:03:16 -0600
Message-ID: <20261213050334.4145299-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Christian Ruppert <arc@gmx.li>

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

