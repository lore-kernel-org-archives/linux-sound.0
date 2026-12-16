Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429942;
	b=5RzXcUK+Mta9ebhuu+EPhzWPCftQQNxTREdLlyJnXSHMvrEbwtktUuq97qI/hK4D5z9B
	 n2XYmB46VB/6nQTJLDaGSi5dY7Fp3CgYgmX1AjMNGzSP7Ln5DL/kCNH6ieIMk1FoRVTcb
	 +JwodKHJGgbKVHUdRXzkYoxwWE6anKzGY5CVmxYuBFOVDDFsfnCpn8j8oHbLvPVTl2HbV
	 3foeF9iL5qhUlrJwyB+/GsZkDTrkg8jW5wy+0CmQCNVl5gmaU9ooPuZBb+DuHKBOEYKzT
	 RdsO2UvzGLNsInik1XHI21rDA+dSiKitbk1BFoBk5fDLG/O2oP53oI+6hbDKOWu9bNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
	b=EdQ6WXjJLRwflV/wOvin6VXDdbuvVZ2h7MVKgTDN6oM2dq+Dk/+HSNhy8sUGMyWDNmTP
	 e9QWXhlHKME0EuH+mjcSk4MOnMzi/YnciWICsIw9FDqhhvF9NnrAYA4ONw4EJxoe2onkI
	 KljHSP58+VQ2P4c+S5bkhsGF9KpV04y9cUlArjJ0cR7w1Zalc25Pi86WYhJUiC50jitZF
	 QfXnZ5P05xoh3zfLjgoU3TMX9PSc0VS1g4yvOrDvWK7Fqu5ML2M3ugZjr/KL6sr0whLuw
	 Olgaw3DWJIkFNcErCsBNxOeyV28+P4Uu0yBxFijn5gCJPxhYzjkZFVTf8LDKbkSNaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osO7m9by;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CD1606A69E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CD1606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osO7m9by
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71e022635e7so802152eaf.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429941; x=1798034741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=osO7m9bycTSsIRB2RAkRKYg5ioMvEffs+5txS0fsm8nN0DG1xOym55l3caqnfmN5pP
         GKhOIOmESuYyGE7+khn+xznOm8QK4QQl8GVJF3D/rVOxIJIbe/zvPsz3qTs8RZ2XL0rG
         Rzg1GH8kFCBO8Nyiy+/HTK7SLAa4HxXzkBEKk7juRC6kzUYTAk436kyfw3c5hx3wXBM+
         3E/PR2Uc/VHFsPfea9f7Fa56H3AgQbMWriSEY/IOEoLTDYhaQn+3nRc3T1VGsG2TEn0e
         QJpjefJEUrHyYK+yvVDj/0jTUIrfWU22UqMiwSmdbNcAtzaGd4BPBAgoMaLsUJIqFDBd
         9xBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429941; x=1798034741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=BkDEINV8/ZUf2UPYNsh3GiLyyqsMEfJDZgnaVemc3VmEOsTkEmdXC7x9k4itkRKkok
         qisH4TL6L7RsPqH4HkIXNNTHAkcKeWhPf55Gb//7zBwSW5newp3lz3A7GFVzYo6O1UxF
         6St/3GvMhpcnrLL9tdziZLCYQ2wkEc45ocwbK1OmxIUQyjK4MWLngRi4lpOuU/Yircjo
         nFwJV8f/kUmTTpVe1FIaHzIWNRQL/fjJ84FlCUVvOiXYsmYTTTqvzGyqq4KTzi9pcya/
         r4LeDLi6qZbWKnJ2whl/7wTljpikcW6NFfRh/KZt9TxRa8B+pmKa2gIODFBYqZGgPjiL
         72Dg==
X-Forwarded-Encrypted: i=1; AL+hErFoKTC2Ewp9gAKwOKUEJNzEmcERYcKsy9t6LZFW/lDDUCW1ta1AMWvuo8lmI6Od8n5R+OoDVPHbvANmcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG937wPUYLVRAoTjchVOBGtwHtlI2f+CdKRrLojcbxcFB7baJP9
	ouZmRjuDLBVdrmRYveXzPvYPSkSvj45swhdw3Xh2bzAqi52IgAJmlh3P
X-Gm-Gg: AZFdTZeP1/3sAY1vsOFdrjT2C+n+FJh8VmvK0+a40MQwfu+6slngByhivapVv4zh5tx
	qS4fxC8k01wIVksnbTZE16M65rxtW6xa6z91q/mfFYF9tLGUhRoUGHluXKKX2sVqBWHb5TZlX1+
	/Ja7IZrjgXgBtYb2HN9ZqrTrljEFKNyRyUUROo8RUGAwN0kgknEI9QBqxCNLLVLks+zFli/sYyo
	opLCO2J2LjOWOncBri3x32kxJzQvHpJhMx+z1NB+mPy+CNRX3OxLp2r/7T/xq9CtPzTLpOoEkPd
	9fMBGjbfxAmmAOIfoZrD9/Hl4g04r+uVjmBpGkEX7uJugnPEDTmSf7xEC+EYx6CQeOuev/Nhqfb
	rotgHuFEhxytfLArT0hDrsHhk5uZ8uJuwBy1Qg3un6GZ7CUpCGCgH/5DhV93eu/pPNWwO2PzsbD
	0/Qlz/k6/fgNRZl1nQJsPe77gR9p//qW3iVuiSLBYfOhcyUB/f/psYZoH/9Bs4U6SsN/QoMWsL5
	aCk1RN5nDDk++kmcOmPS2YoKX4YoniUEXSDoohJD0JF2WDQxrAyz6a9S//bWGe/23A4uUzePcgJ
	1JRn4uZTOTbrcZGWwuIC6DGn5cdcKWOOWmATDDpY5qpRlZ5wDNNC/hEEidpXkZnoBLU=
X-Received: by 2002:a05:6820:1e8c:b0:71c:5a4f:cb with SMTP id 006d021491bc7-71ff7ec51cfmr1392052eaf.87.1797429940709;
        Wed, 16 Dec 2026 06:05:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:40 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 11/22] ALSA: mixer_audient: Add integer range checks
Date: Wed, 16 Dec 2026 08:04:58 -0600
Message-ID: <20261216140510.908450-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

