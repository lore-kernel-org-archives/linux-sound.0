Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575604;
	b=bOGAAsHx994su4g7jM1qGz6yK2V5oorcIq5DPrVEZbb0ypQodmTBysbGV6MwwBHyKvFM
	 DQlSffEosOFblvXUB7gqzJH2k/vTkxK4UJbJ+bE2dXby9U4rqx39VasQcA2lGynX66kZb
	 xFmtV11EfNiCvOCiHlmBimXWbhSaB/EfsaHK8nY+RgLyijMzUg74F4LgilU7V+esoexPM
	 AeBPhdsXkwRH7hGhgh/mh2OT/fxISNGyBS7uPpT1gqursA4bCMhqJt7Z5rIRKQoGxxGFH
	 X5PQoel4fqitIAjPbnJIk3IljDVUgQKvL4fPh/hFDUdBHCOhJhtxkQWUYxsEEDOVwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
	b=lO2arfTRs/qSQA0JroStosABg9F0Q5xnCgi1w8Am1RUAaTaTPC59oyjB6hoIVhc4i0wp
	 SF74TvOJPC8TMIyemAv6gku+k67WFZiIysMh9Z46UZWqXGL+s+YGdEbEOH+JElE5/t+//
	 BzsVc6JmB8xOL5oNVfRZXxs093MGbPDQlIFnDh7o8rQYz9jg82UE1Nx02oCXhJePU6nsw
	 r8Of7Giv2/GjPLRzDPRT+D837Vp8TORjE5gIvANTZq4yxwxhqSNb9wDWCuygj9Wfer6Xq
	 IMeBjhsn1Ulrosp3ombqmkEju57+eBXfPUmJsZ5RjI5CIAGpMIQJ1uQBupE1aZzlfOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBjs5Rfp;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0BD606A338
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0BD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBjs5Rfp
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86408192288so881670a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575603; x=1797180403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=cBjs5Rfp5CuZonO6h8SLM9SnX7GgJVOWurD743XDZ4u9nvzGyXXwgdzhU+JTgekk9U
         WIjjVLce8+9VwXNq0VYUa9WZx6QeAt0DhwmnAnZcK+YdAdlOTyx/nzMUsDSjcGngpH2c
         0jBMfyUn0dDGvzYd4ScDvQCyGYT+GD1fdraSwchVDHXFtApfTrMP5yRevJlABBPeXU48
         4sCg/NIANZx6JLHgaGv8wKXAiMyfrfu9eh4aL9sJ2AdWskCLRs2XSEBeGtGPTcsEcYeP
         1VkJvE3OKDK7iIS3i1VWDuBRdMyCYNeK3i29JvcnUHbf5MTyJhgjCQQTE9YEess0ZNc3
         u0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575603; x=1797180403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=AcKVrLHKOpRn9x0i/4ikez4pnxHVdGVBa1n56jxs7Y2gsYaS2L8epKCWzyy/nvkojS
         ORaFIt4uPmGBg/ivvsXlLZwzareKcWerxIwsY0gybxdnH0DYFsTcY9pqBPhDmQO3lrFO
         Dfn7H0atILr/06+MVnIoYJ76z3Wf3nJLM1ee4zvCDwKz/RZbR7qzOHD1LrX6FG31bP0I
         oun8oI1Cddc312xurAcE9C/laz4+XH8XvU71mYdqkAtp0mNyyGBzwO4KlC5vBxQuDGYB
         pVLt1bODlnyCwCaeEplYx5eamOjg3AMaUdldsR2tRzDB1esoQ6J8ZOosgeMg28lvygMq
         /Z8g==
X-Forwarded-Encrypted: i=1; AL+hErGV//VrGvJqLMV5yU5LvCeupCcQOKT9rqXbz+1/HnAZJHvFHcWw8PhJj+CyHgyCcn6rJ1WKD4IdqdkDtw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mJEjZbJ7OS1v7e6O1RNDExkHEw9mNuwU/CXJA0eSYi4oq7C2t
	/VPlYnyiOOOszKROScs0p3caWGSVch4hiZIYOxL6krT1WJ0Mu8An02EVdHEddeFAWMw=
X-Gm-Gg: AZFdTZchuU2twMIR/DB8lXEAzBT6w+Fu9Zy65xir+RAAIveyB1fKMCbv9/GE90P9SAC
	4ImJpPhgCa+ozit/H9OudirDhbUMrW+GS/WSKewI0gZEUnLdsfff2f++/ciBqMUC/BL4UZuvSqv
	I2X23C37XM7VZ1vKULy74OzYqvt028CseL9CLvsj67mhWAaxojN/wVWBrj3uW2snR+KVJQrxVVq
	/9mhHXY7QLKYdObIqyi5e3BMFX8VtEopHj+qdNbgmC5C/RzdvDJQ8J/npdB11aRaDCO57FOEiBZ
	JkIrwP2l/PM1TDpJVPwK+kDHh4My1/Vldrcwo7CRNLlB3UPhwJ8xbLGLcpbDSyqwpE8VpDu/0wK
	qV7WQFoIINTnf/Mbmr3RMp1ZEMVKQ5/t3NXv25aHY9NmKH05MtqpJxN7Xs0zWBQ+zeCtjJUMhqv
	1EzoEfNF+pMJh59QwYU9XmcTAkj1Ep2BIVAgbMmMMGtFpyWFyhsvcbPKujVdi+txrlSi8rT4ax/
	03iCwgKP5J2sd9GPDtzQuXYT2GgLxIXTpEUdGJAO8GRBvK9lFSCxoTpa5UdES75www3vhCxPbP+
	ObSXHixpeJdBJi78DbDpPxL+6ngcC72DnkXBkoVF4maYQw==
X-Received: by 2002:a05:6830:71a8:b0:862:b733:c7a1 with SMTP id 46e09a7af769-863ec113239mr8761662a34.14.1796575602884;
        Sun, 06 Dec 2026 08:46:42 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:41 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 08/21] ALSA: mixer_audient: Add length check to USB transfer
Date: Sun,  6 Dec 2026 10:45:52 -0600
Message-ID: <20261206164605.3509988-9-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 63714d00592c7..1f3744a7c10a7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -244,9 +244,14 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
@@ -258,9 +263,14 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 
-- 
2.47.3

