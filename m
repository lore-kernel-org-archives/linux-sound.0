Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138263;
	b=vYUcK8uDKUGF5MdUr2sAl0iWCb4kbNamr7GyeHtxwBUdpwY3O9H6Crj+tG//32n3o4VC
	 DvxeuAF3r6qQwR9OA+q7oSAlhly/eiLHYFFo/GMbLvvA8RZyfAjkSlurr396YvEJqmS+a
	 5WucJoHzPpsurQyD8Ow/2vePyGuBHzy+Nb6WWho+6RJ/F/CyaUYbafKCUjiRpvUOQ4Bbm
	 ij0OFZf+ocNutvHcE+ogUa05uvEQhFFAZ8MSGzcf371/BRM4Ar5NH3lSO41xTjgp23s1A
	 WPYTdj1Whb9n7CEmCayahvuFRmPZZOYq1Q5LF/bnxPuc1gH9GcXR1wTQOLIPgKwjvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
	b=4b3Gz4VO3g2/+hABHJ5DFFdcEEkr9tJWbAt2TkzkH91tJjohKrEa6TpHJCVBumZ4MOMw
	 c9au8GDZypIj6ZSmOsJpyAFl2lMvd6TrjEpRxibnSAG28yWtSVWsxuKKOCIsh+1y7M/PQ
	 LouvhdgoYCK9j/CmAT/rbLbuEs29Qh97Gvj2b+eT/K0yiKCm5c4U1tsA86K1XHvCIFRSL
	 cgXmMrZA/BX26VUoAePJ+9mCx6LwAYL4dpihIwovEcA8cPGuC2MnqUS9slcSn8F/abHke
	 YTvhnuUNgC+pLb26HEx9CbcI2/sq1RTDWIgJSf2A7U6ercprY0Hx98L49PZBhs46W0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWeb7Oz8;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DB4606A680
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DB4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWeb7Oz8
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c60b5443fso363488eaf.3
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138262; x=1797743062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=ZWeb7Oz857VsVMYDVZkKDMOyu2SOAffqRzc57IlkgAo2egXwL/i+kAEnil2x5LS6cw
         t69EuH7RB4ZZwgI7n7wvZt4gH1g1Fhxag7jfkaBkk93R+V5Ia4sKE+hzOah2sKxQt3sm
         uvw0FcJxTP4Jxgu94mxKDeLdPYvF+rE6HGGcwMPVt0K4iSJakwayG1UqbTEaiNDdZdeO
         N8BDU8NBrRQ4E8J5VLtw5VPc4TpOUbCVI0HHh4sDNYC8o1Ugd9KtsTSQE67lrw1sDxd4
         mmZmD97JJDHt71g3ck5H/5Ptdh1qskO780dCE+PQEJSRkYrZau37EuC5Vwyi7lX/bPuj
         xvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138262; x=1797743062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=w/Uz6766Jp4zAAXjq3ozkYDUwRlqwC+Xf5ZVgwtpE3i7rf6+AyOl0DQ1i3E4jm/zSy
         Ibty5mq2elA6iaz8KIzhylsCwRHeFNRc/fklIiqAsEQV46WQd1eC+xlr3HwjnLhb+sOh
         7MdoIdpVeeYmPP1W9sLohnePN/Xkt1KLTfP03xeH5mAJtTGaxo6SmA7GpmDSIfvzH3Jj
         owwzHdOSthGdgt60N0zXYvAZtAhEbMTRtRu14Hz8t5EyC2qbINuRhjP6s+POVm+7Buo9
         8VqbhL42tEPwFC8KkuDeKTaHIa6tOrexprz+8zhC6Pi8PPEJhTGdOpgR4q2hWBoZY2Kb
         D0rQ==
X-Forwarded-Encrypted: i=1; AL+hErFg7j2Lj7DHqaFDTPh3Q3NfKEz8MAlXQDB5+TQ6Q+7+974VOlv3wHTCav/CqOF2DHJuoxHE45YUjadKcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n4nC+XfnlSwir443EfebOebq0ttkkyukdWC20SxQiEbulRWIq
	+MmncxlSFKtH3tSkgYPG1PqVGfw5PjO582IiDzwVne9ZofIdovK68icG
X-Gm-Gg: AZFdTZfmcSEgENnoZpVWAIpoSCHTcI2GwMauDYRauLGpwATZWFK1Kr0VNgUz8zXtaxH
	yGgQtV7TF0i460K0mJlMCIiFFLSVKWIVcITpYiD465HPiiZzJEnzfMl6HHRpMgTs6xzos/CHsyr
	a5iYQpiRpBPtpSQFmNe3Q12putD843FF5PtlQQpt88lF9pCk/D7XvAPtume6vK3wp8JqSOpvIhD
	sUkj9jZ0BFAKgR1Pvyfsa2XYXs74zTayITNWJ7VKCaxK8Mbn1nJw75F6N8rf7bnXr+EQdypFnw9
	OuyFhkBSLEP7qZDj1QHkEm40nf6441x2GH3B+4gho6JHkcJ7I9cVnEir/EahjmPZgmmR0FqpmDZ
	DSmcDxhUouLmsxfzlFPDbp7/uGeqs+5yI6qHtZr9Mu1zmB7P3L/HW1OV0qnA9LzHh9c2MMlGP9b
	fFpfqgIW+PQ9lESBUjQdMQjLOe/rAvbbx90m4MKlCO4kgR6PSueaMgA6gxvLD5ipgupb4MRyr2I
	HAzkwTOk2d/VwrngOrKSHPZFjG8YFbFl9IXHsrNWUCDm87UIo3XowO1EX1tM8ke0wouBQOj0NWO
	o9a0Fx6RRAWtR4PU/Inr7Evgpws7q7ywrz7DU+PRPvMWkg==
X-Received: by 2002:a05:6820:82c:b0:71b:78a4:3892 with SMTP id 006d021491bc7-71c6252d53cmr2805160eaf.85.1797138261722;
        Sat, 12 Dec 2026 21:04:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:21 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 12/22] ALSA: mixer_audient: Add control initialization at probe
Date: Sat, 12 Dec 2026 23:03:24 -0600
Message-ID: <20261213050334.4145299-13-mrwillporter@gmail.com>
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

Add the possibility to initialize certain control types to known values at
probe time. This is particularly useful for controls which initially read
wrong values and for controls which cannot be read at all.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 433bb5479d8ef..70ec3274a5e4c 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -38,6 +38,7 @@ enum snd_audient_type {
 static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
+#define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -49,6 +50,7 @@ static const struct snd_audient_ctrl_type {
 	union {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
+	u32 init;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -533,6 +535,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
+		int i;
+
+		for (i = 0; i < ctrl->hwchannels; i++) {
+			int ret = snd_audient_raw_set_one(mixer, ctype,
+							  ctrl->val_offs + i,
+							  ctype->init);
+			if (ret < 0)
+				usb_audio_warn(mixer->chip,
+					       "%s: cannot set channel %d (%d)\n",
+					       ctrl->name, i, ret);
+		}
+	}
+
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
-- 
2.47.3

