Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138254;
	b=zZPQryDD/cF6hbpgjApHkjCNXWR70caDa1YZ6OpdcNvdhotX9FeLhT0J6DNBYkV+jFl6
	 lGmT9kjuIb9G+80au647np8okq/jpq+Z/qG2awSPIIBF8wi9MoPdzU73+X8PUfJgLfr+s
	 VLM9uNddTwf8muSSUIQmeCJKn3iM0bZXO7f1BTxC5FNvthnTEVEHsgTC0Qz0ZtyIkHUMT
	 bP/s9J5Szvc9C+Db6Zie9lJTdhL8PjHxQOf9hyUb1di6cQsRdt3GbRdrU8KaHG8F2zznb
	 jSK+9MtssDfqe1wR/EoxesvUY14Rgp+jaKQsD6QJ9ALRzKSHl/bH6vXb+b6oJBDQTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
	b=mTMmU8EWnAgrbaakaU70EIJWewrgdvohu9rQWFC+H1dpcWZ8wCZ29Yai2+srGphD5cNX
	 GJE04Ork3ZR6XGc/k6NNZ3+HdGAid14c0w75do6GQh24P6NZw7oj3DMAGY0Msu54tPGMO
	 0xUAqcWo1a9F7djnE3b7m1Yip+HZ/zRiyRKTilNYGRNvcis7WmKmnvlXaPOI4EcZaA1Bn
	 KDY8Jeu5KWZFfzFfxoILJEDiWRebrav4aeU9sm8sQZ3sltfTBHAJj1IEiuxeYh8tsiBdL
	 nXAcR7S0GxGBEjGmq7PzP7CMXWT5obRWo3mHGv6k1iwu4LhpRc7fSx3Q3d8xKfR9Rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="prsydnu/";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8232A606A32E
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8232A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prsydnu/
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c451c1efeso1688355eaf.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138253; x=1797743053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=prsydnu/s3eYPoR4qF36eD8cGRSNTvlcW5okvNvhbMI5n81GO7tpL8DFosddZ2mVIR
         Un1ndszAT7/i7UeEmOuQdN66kyEh1ma0pdlvsyxdZnplC1p+XszWNZxM8xlYOd1l+u5+
         KqnKP8m8ysULMvwS8MEgi9opo9hcc4d88mKJ9UMnKLfh7p6YIMmAm13YfzL59ZveYDA0
         RnmqwdzVvaJleoY7gwF8+ao8ihfnjiXKf0DeCllsXkTwU/Ir/ZtGGb/XBBP+xeUZXcXl
         jNALDkCUnHX8HXvOa+IrPqclGapc6WMKv4USC7uCwnqXsp9If4WWdGlv2Za2BgCina26
         LlBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138253; x=1797743053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=09lyLyvPRJVKdzk0+beuzg9r3LtbiuSmhO6OignItRn4XdTa1yLaMjSQ1ugqOxrtOb
         Y8uuXs+TbAz3PFJ4/TqoL3qR6ajGIRhA5tdaN9QORnxLXe9+M1m8TsUCk10eAcoazdwT
         B6GItMotQ6rF6kbQmd9C/CO4L+oKLZAfhhZhcn8cHDKjU203S9edaQoK89MXilA0wfY9
         OpuhtrXUZyDCQqd4Vn/VIk4MLPe2PaV45A7UYhUb7lWPaT4TmyNoS3Aw84t9tR9Tv1jB
         s0AT13vxKWzTMnlzxxqCimd5KwKecwXOoE37u6dj3oQjPaOJhIEMCuhey9fnZqCvZvCz
         iERw==
X-Forwarded-Encrypted: i=1; AL+hErEpCCTLu7AKgliy/T1Ufro1UzfiWYXRADeY4HUtBSfYu9LnJLhAHCtZtlNW9F17vOW+hcPYDDNRNzzsDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+9N54C3ElTt6bsHDUgoY/WyztU2gwcsTUemE0snoGvjmg7qkL
	dJdFgAjXl+fQAcjNR1UWksNFOLkbyKV1G3OTnvBcvgVJ95O1KR7C92Qu
X-Gm-Gg: AZFdTZe5s3d1XCICWh2dCjV+VQWkIOpaLJP59VtwAr7vPLIBYcAheMKvjwzSEPgVwEN
	/cr59SBOXPOlxhZECLy81EPaJOw39Kg3s/wMHm3VHfDDKrVOIL2kiq5D8Zf5Wst6y+pmya5RVQA
	7IF66BGQAJCzvULdFBkZmrdJzGNrOLQ3IEUHFdAwyJmgr2hAb5WbslY3xBkB+rBIrXdDBZD5h4l
	1+J79J437aAFphKtMkxYiH36gcu+05WE8E82FNBzUskS/Fsqk0imWJ3yFbeWKa2SdWLrbGIGBrM
	RaGxt/Td3kVR1Hj506AUjJ+34RmYnhp1Xc8E58I9LxIGJCXYbhUpHXIq3Rhjkf9PHliX4tFcKCF
	oK2IJnjeIOh9a+ysOucxleZsQly54GwlLFuTAPTaedRL5gmV8VIGoUyd5gl18aaiCn0Ee4Wr/tC
	5O8HEnqwjLElEt2r0HXx9uEd2Q969X8J/HT9mxwMo0JaEE4PGaZuXCYAzU5M6V9rDauwHIlq6xR
	3JkeQ6dukT/rHO2bIS906zQNWKEFFVazQwtRi6hjh6+s4e2TYuhAquh6vdI8MqYxvTwJYVOucsf
	zmVpbkYFoMmaEYtcNiViNzeGEdExcUeoeGdtaVsqzJMOsA==
X-Received: by 2002:a05:6820:188a:b0:71a:c8e6:6d75 with SMTP id 006d021491bc7-71c623df357mr2596430eaf.62.1797138253478;
        Sat, 12 Dec 2026 21:04:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:12 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 08/22] ALSA: mixer_audient: Add length check to USB transfer
Date: Sat, 12 Dec 2026 23:03:20 -0600
Message-ID: <20261213050334.4145299-9-mrwillporter@gmail.com>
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

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Before this check, a short read returned a partly uninitialized buffer
as a control value, and nothing detected a short write.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

