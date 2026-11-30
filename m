Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057119;
	b=5HaQovzJn63em1MjxlCLrq1xdV5mQmiHZCBnt0ra3ucSnAMrc+A0KhuhDG4ClPt0KSvX
	 m23NUa9rsxwNBaNrUS5ViRKBf8UWzZMekJJN9G5gXDc30bbYyaV11J3fswqpgBn3/cWz8
	 65Gt4rFSXEQ58Ky7xvHt3JuISdH+TwqICZ3GNkMLPZB3KH4Swj8i0/+y/Wt3VdOSIhazG
	 4EjKuRFqz63C+1bcWh7dYdQdmKlWV1bamA+EnPSSzAAvou9y/DsosKPqrWDe7+zGq516r
	 efF8TDUwwezKQjz0nBanMj1+z/vBgMrRholMoDeBrWcvV7E540x5Ay2hkRf7mrENclA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
	b=ytQbeLBEBH8K8kJdlKmyHEs/NuT14YnqXhyv9WxZ27MjqoD57ffAG+5+qHbS1kBTES7L
	 PF8gN2SY0ebnCDwJDn6mkVn5d7xFRwjOot96j3/oEk3fdge5NvdSPQMUa7mBUlnQEaWgh
	 e3DrLliaHLw3XNNfaHqgjiegCXctmmHIm+gb7nVJVh0U60BRY3fXU/KkqfhXDSvvy06iS
	 FKPgf7NgiLOPd4tTcbphbE/vAmeV2M/790A0NTbdhg+8/TNQK1XHnyg/vCA87ErlAAV8G
	 nQ166d+y3+4UI0AMIgUh5CxBFhETkcRkN8HTY+N+ZkbyacCfZeiwXrob6AqKsPZpNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSS6BZd8;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1D9606A6B8
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1D9606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSS6BZd8
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71aed54d4c5so6006079eaf.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057118; x=1796661918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=fSS6BZd8dQYxDCvyvTSpGVN1w5HRKnq9L4W3A/7Kj4HPbv6IWlPz8+CxRmLxVjsifb
         ekXYqiyXOHL71pfEJC9rj9tOMiDxP26UyrgVA6Tu2AeVUrqwfQaUzKtVyRS4tuxGEosn
         Smmrz4a1zqX/mUCN6sS5WCRgin4z9xS7qsjyXjZU0jY61z1Zc/Sc+wkj0bHQQAtnYO1h
         QJbCTf4CfOknSnKIGOeFsDcI2sbC8Owgii6e5hAiB3YG5sW0s412iVwjTfIoWEWD0dqk
         eyHCm9lbJU5MhsdBiUjLnXxaHvHOJD1sMEY1BH6mgxfdmCVgjOmbBVFUh09qWxHR9L4M
         sw7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057118; x=1796661918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=ZUTEwoGEPiSE6E04uUU3D77pljoSyOUM3xfCfjl3wpiGkb9WzB1ttHEbpkAvacD+z8
         1M2ISADvwjHv+8xiAf3Ir8I+FrDK18kjS04Yfet0bgcyszxbUbpBA8ow/JD+cE3JW9Zs
         N/C76nur9WzyIT/w5dywIFBtxhZSkTIloUIvdGDSqo7IbsbkbevqYmaPwrBTKfbNHEv6
         iF/Ov+ZFwk8jjG2uQDFu3wWc3dkEDGrs8kR53039M0b8zCUZfnToEsJux7P2aqRju+O8
         RIfYQFsu5baDGU0INzHUqSitv8RzqhRj+ILM5zzCWDya/3KsEHvpIsDsURr/91s7FzXU
         pdlg==
X-Forwarded-Encrypted: i=1; AL+hErFI6Na/ZZ/6MLB8YoTWPOhYtdPK0U4ckmVKmwsXftQz2cW3NpWgGbrXPIIrgmKx8+5i1VYisJOkVTfllw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bn3OOm/oJMRUZOqVRZbVuKEmEFQF5YYXems/DjbySmeGG78uf
	w9j/ILH8nNeyGPNWEiMqD2nlEcgnQkb3IAF5tAIjL+t8K4Ra4tysMEDR
X-Gm-Gg: AZFdTZesQIptOC4b22fLSDdfCIeX0SW5h9dzgxp93SdJvTYps3uApguwa0sG9IATOlV
	JrZVcayclTJiRNanoldff0ch+FDpFysr27/CIJiOlpMtZqyNaW8XlWKQlvonszqe1Icgdz4qsdl
	LLYcd8PxutleJzNTE9IS6dLAnS/eDw+SasBQxClTz6Z4wwZy5d8z1KmmopfybaWyMqzgcomepi0
	W2+36LjBH1oFAC6r9+J9xel5kSVmY32Lj4BbqRyTIWfSaqK7BIAobNAjiy7xT5RWIXaBY/RL2Wz
	LdBGSjp1SQdU8TVM7+Tkmfa0/J5uU8ZdA1Djx02oFVljMtSdvk4vvoocouUESBh9TJnAifJiuB+
	oS4lUEwoMgw0pRLu19E92T31aZIwB7PxHbpTzEdJn6ayf4zPzXY22hJQOXgBpnhQFWX/ReB76CS
	rIIdMpg2Tn5pm2gBWlXRLUv26gjJqrFMn/7Xh+dXVAZNW3khk6alLAXR4CDvNpoNE+pPkAXm9Wi
	d0RYR46/oLNJXJgewjcsk6zI+6T+0azD1w6LTh3s4bcQnLg18soZElfVa1Z+rcLfWZFTxMU5bni
	CH2FOMoua77QC0GIjsS7J9BFE24JXiEXwBcKfaEeUODDa+vt/XPmeFOy1Z+oBtK+ygbM
X-Received: by 2002:a05:6820:894e:b0:71b:bfdc:4579 with SMTP id 006d021491bc7-71bbfdc557emr1045369eaf.27.1796057117803;
        Mon, 30 Nov 2026 08:45:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:17 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 13/21] ALSA: mixer_audient: Add readback-free parameter set
Date: Mon, 30 Nov 2026 10:44:20 -0600
Message-ID: <20261130164428.2930348-14-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

