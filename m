Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354002;
	b=PsYZqidCDfKH403MIVyjeidzvCL7TIQ/svoGAMEpacNeaL+g/2t3xKHHSYKljU3b871L
	 aVdwxLsr9/yx9k6yTUIJ2cLu6n48ApuU7F7eYfXF3eKOp/WIAt7lYCBPoL2A1GJ4mT9Pg
	 stgRLjKRLiTFnrJLM560TVEHqbZksS0MrJ1OWLkYjMsxN+bDok0ala+bqcWhBUQHh73tx
	 Fr5JGcoSUrs6KMpEWe3MVtLGPQJFD46XCC/jtBaFoBG/sTr3C38567bKICLlyA0oc0F3/
	 +7at9NcPa8F7j7UZLh44lEi21MKlPa4z65NwY8PR/BtzuLBXnaGCoSxhHNbIlB4DxYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354002;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=IaLIqCnnhkC/GvFeAMPajtJDQO7qx7OWeoxPpU0XMcD7RKjX4Gj9XpYh8Z76/w3ojvtx
	 Y2PjotWOcCrrrcBECHeGqq4JjEV49lwZ9KLRe5kIBtgBuqK7aoq4tLU9CI0fxK02FkD22
	 ccQ3I1cGIuMTn4vNB172LDd30PzFn3IRzHfyDtuiwzrPKa0I0DlDYTG9bSMJYNycyu60z
	 ueMotXnOo9HWmvvuV/m+vOlhTML0jupHp/s6fkoxBh42Agl9Y9OiREErWX8pzopR7JU4T
	 A5RGKybUB1tyYieR4gdNHQzOqXWPIFxG/l2NNL6P6RLkt8ekE0v5qqeR9f8xQjXkBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1452E606A335
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1452E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db23d8892so514392d50.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:13:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354001; x=1796958801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=uveHivIE8u/r9Q+rGASJbJh4QQ1K+htrrNr8Q2YgtEs9S0Du+zBuFxwFZxQwbEnVLp
         aZUryVZHZeJ8U1dgQs5U4DnzA53YXRFw8G1mn78xQ+8wLVOwLmqDsIutVhS01zEGwD+H
         8aTkbeTBpCwOl0QPV1PQtHQi6suvb4ho/eKPChi2DEoL65u5jZczyZjtefReGAL9eZ5e
         Lf8E3ZJhBORjSQl3AOFJJYWWcAWVabX5WXsHnWnGDQljP8PClMb2DzfQ9o5DpETNJv8T
         EzIbePKBgOFgF6ddEpy1sSat3nv9nDibLfUX8/jVEUWzKMnP4gH9JUalmDhRSs4fV14w
         PYUw==
X-Gm-Message-State: APuU4Z9kpL36QjP98uwYRXV/SZMdhDfcdL9sEZGGPg1OQbESYIm9H0/6
	ONA13Bsyt2Cao43BJAFOsFYbOrx6t5Oatv/MrAWynq49VV7NSMLhfK4R
X-Gm-Gg: AZFdTZdy6rcSMbu0I4dgu8aCsWned5ep+IxjFRHewrvogfbFmRQCyRCFlsUpp2jDQ1r
	tnRvwLJaeS4LrH3SKdnIa669POPm7+9HWTvrvrVhnRUyVnCVeSP1rskfXiZadIPp5F8c8O7K4rS
	NhHr7v5dBfS9B3oIjF+jE47f2bpCkWeQPTmKHwH0mMO9Kfm1UB9PDfYxemTu6rHLsVb4DAHiqoo
	hcgIGBSTwIbj+4asdyyXqKoSEIYiOeNJgJr+Wz/3yoHYNQiVRUhGIyCc7TSkwYIneJ60NQAJZCQ
	3OoVpLgZ7wfmbMPJEBM743osYTeIeKe0g8KTghJVAyrWUVtvLaAlPsaWzV33PRQmKwPR5jzxpns
	nKAtKYuYmTHlqw7LGuTsuU0wezqURP8aPvIIgDu83ErM9N0mwyvmlBHKAh9SJbf6oq7VcKjnQwK
	telnCmrP05IPO7mQAM+DW20rB918VnUsPqwBTRCuRMQpjt2WTzabq6bLzRSTepny6y1PxeWR/ue
	qseG5QnOmfScUDSQ15l9VS3tp7Et5SX55Py+gNBFQ0yyMfMl9fHUhGPXWnIRU4VtBA/z5H+GAj+
	FzHQmmOdwrcWT7ws7JxObkalifPsbVkUX/qp6qMD6E1Y8/P378SVM+6btSBrjEQTz4u2A0Zu1Rt
	3JqfYvc0Z1NC3kxXOwT14mn+tMNaDg4aR+TYbvuRUfPWPfbdfSbEyFqc+mBHpCa2WcYWXHdrKqq
	BJNA8KPOaZLK2/VehxjX974ZyA7KFFwg==
X-Received: by 2002:a05:690e:144a:b0:67d:a3f0:7d98 with SMTP id 956f58d0204a3-67f7245ba4amr515695d50.81.1796354001043;
        Thu, 03 Dec 2026 19:13:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm502685d50.14.2026.12.03.19.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:13:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 22:13:16 -0500
Subject: [PATCH v4 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-omap-mcbsp-tdm-slot-v4-1-08985f4284f9@telaak.dev>
References: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
In-Reply-To: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

CLKGDV is bits 7:0 of SRGR1, as its comment says and as set_clkdiv()
intends with CLKGDV(0xff), but the macro masks the value with 0x7f, so
a divider above 128 is programmed 128 lower.

Mask with 0xff. The only set_clkdiv() user, omap3pandora, divides by 8,
so nothing changes for it; this lets the set_tdm_slot() support that
follows use dividers up to 256.

Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 sound/soc/ti/omap-mcbsp-priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/ti/omap-mcbsp-priv.h b/sound/soc/ti/omap-mcbsp-priv.h
index da519ea1f303..324c5d7d431d 100644
--- a/sound/soc/ti/omap-mcbsp-priv.h
+++ b/sound/soc/ti/omap-mcbsp-priv.h
@@ -136,7 +136,7 @@ enum {
 #define XPHASE			BIT(15)
 
 /************************* McBSP SRGR1 bit definitions ************************/
-#define CLKGDV(value)		((value) & 0x7f)		/* Bits 0:7 */
+#define CLKGDV(value)		((value) & 0xff)		/* Bits 0:7 */
 #define FWID(value)		(((value) & 0xff) << 8)	/* Bits 8:15 */
 
 /************************* McBSP SRGR2 bit definitions ************************/

-- 
Git-155)

