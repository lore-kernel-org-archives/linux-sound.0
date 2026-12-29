Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571149;
	b=DtXUjRVDVcI0ueCJUiBuvmBwZpB9FGOmdn9XQ4I4Emgwgy3KlQz86BGnrxbvsbn1jWqP
	 78B6Ku+mfZFxldRJcDJsnq0LaufvSn42r31DiBaKjBfLqFit6GjKkNPWD/ZJ9W3SNXgNc
	 XgGKK/Yh0ETFnUW58V/VhA1HkXRh492ZdLBwtR2GisiwKfTOV1m/RoA2ocLCOzxW9bS1D
	 8lIK8MpR6bB/eeOIogHYNv2Nrt3okX5q6j/VnPtOu9PLOq7BjIhbyHz+pJ26iCKaLrZBR
	 pqNfLU6SwYtOFxw1EfT1nCJk1qb5SqH/QUYNdarqh8oPhtk6/dNxs2AWcvCj3g6Y4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
	b=OPDqucBo5FLklRM0skWH2Fnz3jNtb3hEo3Ncmv5DZRytw/LAq2AKjxF7v0sUTrJv1Ff3
	 n5insLTOZY8a6XaatRkxze9mB/bwOXDZ1h0W4Mk2ZjFD+LP+ljVWeWyuiTbdFrWIHbJ8p
	 K6AR+cMAPI46cXd98IwIn5ZZ4n7jkUNbFHUprHlLKx8qhIp69HE6uiGUqU8PCWBDlBpp8
	 1vEflNJxanU2YDsUoXb4i8sWgOXMNR8y3z84d4FrieMe3J3kAgIdSCDzpm0iRS2qRXBY9
	 WsAjJA0q3NkPJ4eEQy3Z+aJYzawPeV6V8/XoW7EbVbMRtwWyQJaX22i9MoeGhLUs/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9FD606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 19:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so44312425e9.3
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571147; x=1799175947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=TXf8yePiFDAM4ffCYQwIkkWZta0ovq862VxMv2DhwRArLjYzWWV1kJokVOG8xwwpOb
         ZRQotHCRIyGYQV+DIFqIopzphJuMjkc73YvN3ncPNPvcKCg1MjIyGFqre1QMRpYoSygx
         j8BchNVLHP26f+ckRkiwh3reMqTIjtwxrrjB/hyk4fJTj0mpQsLHbiDwrWxP5cPvqnxG
         nBiQ3e2p/Tn2npg/BhFYT43kqxX0FGUGKlsR5qBQsDwYHpZmB5G+v4detNgHn3sg9+b+
         W2lathgrhgwRg1GiacRrJ7whf9nFqHaV3Qkg8udeLu4e9ZdK5znG513XqHQYr3YeYZd6
         NNaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571147; x=1799175947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=xT/vFWKBy44bX37XWraWWJ0pV/R3w6r8cusXu4CmitH1ymOLGu91dkRf4pKmGKOyNl
         objF7CMPCLY5m1IygNZf1Rab8PYOO9taFBAFO/YzpZuvON1nGhajJoT6T2z1wA40mYVm
         ukIKJseVXxxGKUAf4f2csE+fmDGKuSNLK1V/iJrRY7mE1jKkx0GSk8ahuuJjoZ7fS7qP
         ZkiqdTQRvVQWpOjAZJRZVH/peCxUO9jVeA83B0TLQwfHXN7LMnj0OwENOJgaUPOZYQ6k
         ixUeim0mRelDGdle3cFRwETxDBNTUXCZK4PENro1Lm8NdSIzDlJffDmepOPTkSmOMbOM
         a/oA==
X-Forwarded-Encrypted: i=1; AL+hErF60Uaf8HDga4UOqTZgW3O1X3DjgTSSO2jccIU+5oN5HmrEFpq9ZgfhqeB2tElOd2aochXT/q3OebMq3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRwbyapSEUQTmy2q7sfbIAcqkdT4tmOhXuZVR7l/I0RU1QEuTl
	Qzo9/HvxKkE4LXME5Jeb+WHo2vsNJrOxmY7ZwzmOttGBjgVYZCa+rJkJ
X-Gm-Gg: AZFdTZfX4B1LuFN/jslORMKueN3ehFvxEdx75dX+cOFXje5jNncIppDZk5iHiiFbrW8
	d8Qm8apeWMpJERF0OP8CBNWxND6Mpb5P8SElVANdpHzNupsLjN9l2nmdKo6BgF1xizxSOrFjzQE
	bea/V4OYHq2pkWatiuKECRAffRF8b2l3W1L3rfiSoKUS3gSB1rzq68UPdVdmjci99CKuZLxBtVU
	89/anVnEGXZq5bocnYT5cjg8xAbbNOnQ5FSh5WzCbWVyklntsstt2rE6XbB/KCGZMVPeEzU40gp
	Jws5phgxYdb7WE6usjrFpRzCpT0AUKAGeMWHOFIpvIrZUt8uVREzd1M0d3hzQqdJEopCmRxX57U
	yZg+xkhM2wRLTGpInr/f85DNdOcrOzJhf/zDTGBIvWJtfDo+sfx7oV7dqgtZPeheJO7Fw0vgGnY
	KBxxil+N6GqoYuR3XjyppuIrfUpsdwJ6W8OwJu/Hf2ON9qLJJLeaJVmISzx7UIiFot29D1sZX3r
	/oul7TFn9EC1GvQB5fHMQJTbWczDenm8fTyThd5g0Re6XLEZZlvqEeKm7slHUWzOceaeVMZzlE5
	93RICkhMwtJ8prcxPiS4IyZJGMNY0iwnjycCuZklNYwDj7zQrKXrYQ5Igb43ni/HyOUhAoMW/Jp
	yBKWrQhEO+d3bkA==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr360799655e9.5.1798571147021;
        Tue, 29 Dec 2026 11:05:47 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm34644071f8f.5.2026.12.29.11.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:05:46 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH v3] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Tue, 29 Dec 2026 20:05:20 +0100
Message-ID: <20261229190520.45686-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223170757.89261-1-roman.stingler@gmail.com>
References: <20261220191437.165424-1-roman.stingler@gmail.com> <sashiko-outbox-280641@kernel.org> <20261223170757.89261-1-roman.stingler@gmail.com>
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

RX_COMP1 Switch / RX_COMP2 Switch only stored rx->comp_enabled[].
The hardware compander is programmed in rx_macro_config_compander()
on DAPM PRE_PMU/POST_PMD, so toggling either switch on an already
powered HPH path had no effect until the next power cycle.

Make the switch take effect on a powered path: when the requested
value differs and main_clk_users[comp] > 0, program the live
compander under the DAPM mutex (the lock under which
rx_macro_enable_interp_clk() maintains main_clk_users[]), reusing
the existing DAPM sequences:
- enable: load coefficients, then config_compander(PRE_PMU)
  (clock on, soft reset, COMP_EN=1)
- disable: new rx_macro_compander_disable() helper extracted from
  the POST_PMD path (halt, COMP_EN=0, clock off, halt released)

When the path is down the flag is still only recorded, as before.

Validate the requested value is 0 or 1 before using it, since
CONFIG_SND_CTL_INPUT_VALIDATION can be disabled and raw userspace
long values would otherwise reach the live enable/disable path.
An out-of-range value like 2 would reload coefficients and pulse
soft reset without halting; 1L << 32 on 64-bit would truncate to
0 and disable the live compander. Return -EINVAL for those.

Return 1 when the switch value changes and 0 when it is unchanged,
so the ALSA control put callback reports the change and mixer
clients receive the update notification.

This also lets userspace disable the companders as a workaround
for a latch seen on the ASUS Zenbook A16 (UX3607OA, WCD9378):
under fast level swings one HPH channel goes quiet and the other
loud until the path powers down. With the companders genuinely
disabled (COMP_EN=0) the output stays balanced.

Tested on Zenbook A16 with a pumped-tone reproducer (rapid
amplitude swings at constant volume): companders on latches,
toggling off on the live stream stays balanced, toggling back
on latches again. Also confirmed on a second unit with the patch
built into the kernel.

Tested-by: Volodymyr Patuta <fiplox@users.noreply.github.com>
Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
Changes in v3:
- Return 1 when the switch value changes and 0 when unchanged, as the ALSA
  control put callback requires, so mixer clients see the live update.
- Link to v2: https://lore.kernel.org/linux-sound/20261223170757.89261-1-roman.stingler@gmail.com/
- Link to Sashiko review of v1: https://lore.kernel.org/linux-sound/sashiko-outbox-280641@kernel.org/
- Link to omarchy-pkgs PR #6212: https://github.com/omacom/omarchy-pkgs/pull/6212

Changes in v2:
- Validate ucontrol->value.integer.value[0] is 0 or 1 before using it and
  return -EINVAL otherwise, so raw userspace values cannot drive the live
  enable/disable path when CONFIG_SND_CTL_INPUT_VALIDATION is disabled.
  Noted by sashiko-bot in review of v1.
- Move multi-line comment openers to their own lines for checkpatch.
- Link to v1: https://lore.kernel.org/linux-sound/20261220191437.165424-1-roman.stingler@gmail.com/
---
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -2165,6 +2165,19 @@
 	return 0;
 }
 
+static void rx_macro_compander_disable(struct snd_soc_component *component,
+				       struct rx_macro *rx, int comp)
+{
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
+	snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
+				      CDC_RX_RXn_COMP_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
+}
+
 static int rx_macro_config_compander(struct snd_soc_component *component,
 				struct rx_macro *rx,
 				int comp, int event)
@@ -2207,16 +2220,8 @@
 					      CDC_RX_RXn_COMP_EN_MASK, 0x1);
 	}
 
-	if (SND_SOC_DAPM_EVENT_OFF(event)) {
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
-		snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
-					      CDC_RX_RXn_COMP_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
-	}
+	if (SND_SOC_DAPM_EVENT_OFF(event))
+		rx_macro_compander_disable(component, rx, comp);
 
 	return 0;
 }
@@ -2443,14 +2448,48 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
-	int value = ucontrol->value.integer.value[0];
+	long value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
+	int ret = 0;
 
-	rx->comp_enabled[comp] = value;
+	if (value < 0 || value > 1)
+		return -EINVAL;
+
+	/*
+	 * rx_macro_enable_interp_clk() maintains main_clk_users[] under the
+	 * DAPM mutex, so take it to keep the live update consistent with
+	 * power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/*
+		 * The path may already be powered: apply the change to the live
+		 * compander instead of only recording the flag for the next
+		 * power-up.
+		 */
+		if (rx->main_clk_users[comp] > 0) {
+			if (value) {
+				rx_macro_load_compander_coeff(component, rx, comp,
+							      SND_SOC_DAPM_PRE_PMU);
+				rx_macro_config_compander(component, rx, comp,
+							  SND_SOC_DAPM_PRE_PMU);
+			} else {
+				rx_macro_compander_disable(component, rx, comp);
+			}
+		}
+
+		ret = 1;
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
-	return 0;
+	return ret;
 }
