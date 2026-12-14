Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247641;
	b=g2kQPOCiFBabYmcWldIvJS5c/CZzxy11F4sLqaV6FapMleKJNAG8C0aVBhD2Liy4fnde
	 6eZoE6xLEEjH2kbB3s2mmJLej6GkF+HQSNNLRCXZ2pVFmJZ5FvFKANIufXvWOwsUKRD4t
	 unr1m4HzeFPjpMmwubdQmyy6Uf3sOAEcj+vaN7EcovQog6QnOEEvvdAvrBalv6/Ej4fOM
	 uFRE/MTm4aeOxM6vSs74LF04zv5pjWHcZ1dmhYzjKFw1Ox2Z8Tapi/NJsH2xun8k1iq+i
	 qs9YP1vsfbQf/avAj+CAn6HBNHNv2KSFig/ljV3wzmzxufeg21uuRgvH9wavPTymIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
	b=jh1DXe6ZCYKsNokHw9ovFe7yOV1bwQF+zMuWXQq4GCw6uehu446RVPtV5CmqzMenwV95
	 qfF+cMI5gVDDCutIlIXiEZiAUFfAkMai6lrtxjTDl2ixTAmDcF+VeSOO0ZWlLM8LU2y8i
	 vKicPWWb+Clw+1ACp3rbqWJR6TOkjpz+L0AI00JE5xUFNUALHwkM5CyWcDpg7I4YO6B/I
	 CGa73QlYhUBoM3jw1NH9lcYNpuBSRbSfWYhSIqdOItI39zaABkaTR25jnqKc0ozoW1z35
	 /n1LkH+SCZ9Nj2JrzaJmCGmVU5ZHTtCLzHuldinTtv/hsBd6EiFNa/GbqNjzA0hbL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8QCQ+8o;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0713606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0713606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8QCQ+8o
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d253bb28so30472746d6.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247639; x=1797852439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
        b=L8QCQ+8oZUt3YuD/7y3tVrmhoOPai2YHNhTReH/oKfQKz+hl4gvhtMXJD3QMD4m3WY
         kelb0XxP0gqWOQTYygXc/650TpVdAR2TX2FSKrU3jwxsrBkuNOBHUFaCkORQt9fkJL6e
         UZbBCAM/ikHn49I1cXJ0N/d7aU93B1i7gTvEUgj6QGln+ZL5MtrudNTwFrgRjs+dZFuK
         A9rW/NT/uxb+DvinP5IjMHC4DVGOx7XBYR6SRb0yd0a3CZLeaSNbv883iaA1r/u7Gsqp
         0zslvFABYbg8MlIqVsOAZsi69YGldq6zIoFkqeRgqkv72lffx5scHg3os8H/7cEXE87b
         BMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247639; x=1797852439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjwKVGEmH59z/7k7iWFVv3vTZCbBVgjkhXfwSLoHAUo=;
        b=S1Bxu1oW2hbzIb9F7oN0O9Yh8qucltrbY0HcnnbqQVokLlav05VIqw8x9YPx4Kw5Mn
         6SwyjzOrtgKu709uuEoO78kTZ9+7XjmXrk3U7ACU+JURHXr2Eut34EGDC7ctsZ/VQ62k
         KdhDEFcxp3c97ldZM0obaZC3NJL5Iw/lDoUsrKh64OBZvpQosahWUGv1Z7v4ivbTI+xv
         3iJF6m1PGv7zlnmONe4PZYvzc+8UxXZshhmQtYx/baVwiVPfbGnxSFrQSI9Q8bB0SutP
         eM3zFwnDJpXg2odX543gfOzESGnq4sLj6nQMyJ4hKysNsJH8pzL/xsKWoghK9e9cVbMm
         qyFA==
X-Forwarded-Encrypted: i=1; AL+hErENLi38vzr6m6p+7QmDwh/+43X1AmwPK0O5DTMyJ7mwlBmeWu3ryYa6fJTuUSG0Few9ugj6rnCy6jfo/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4J7zvwO1fcEwfhuiFwpUMe85EG1OSXV4NLrHtHJcRAkyzRHwf
	7vzG8/UnuGFrOEK8xHGRpKFGZSBvGTuySJJ/7F57lxadv7WnOklhKimB
X-Gm-Gg: AZFdTZe97TVRBd+mJfjz12roMwM1eZO0PskLGxRqBrC9mKvkl4wLUR0Pkvv35NBPgaj
	6HNGaEr/EqqsGUCCzSWOcK1MruWRec7cMzzJFG89Xzp8tBQfr/s18Kbxp9Jh7OYKLFhjvITIQ3A
	446B6d3mPf/Nrwx1FBc4f0b3BOCtJxWYXs3EDTVbzbRA00MQEylLvJ4OW+OTb2nsfr3A6PSHjsR
	oNc8BK7Yc2LQe/33Ht7tQ1Lu83yLrY4zkPrlRjteg61Wi32q7m+KBc0Ve2+6yuZ4f0Mnx/znx02
	rbiqyIS6yllz98DIg+KnG/a+jn+Xc3U4EOrVm3NgNKZRnVR4hKss8q/kn06u7Rn9k8ZmXBe5W8K
	GDXj3TlvxZWF4QYqo+LR17fOAWkQKLKZhKBavewL2KbLI5JeFcWaNzdHJ7RuBzli7pyZeBtMnoP
	jDep/wwbJs+2ZHTLJBgGOZie0tlS9EXrE3+N3AcSHxdNb6ieG1HL7iYmJYgO8B9v0WvxqptTYpB
	LiyIoIg/QF7msIWfZsUyuFQShN4TyBoIi7YBRbnuKzy9SLBi1+xt8mHOcPUKir3+N2nPCk9DGrI
	4F82ZivHx0jR6MV8AI8wQuqFR3nV39SnyzaGZH8N/2VKDrrGwp9OXGFSOCP8/vixXpcNZcV501b
	WXxTA/1qzsM3eLWmo7oWgHdoq7TRx6C/4RUVTP/HnG/tZrgEWPcc=
X-Received: by 2002:a05:6214:5014:b0:923:ead2:d728 with SMTP id 6a1803df08f44-923fc218eaamr116098826d6.54.1797247638919;
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 2/2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Mon, 14 Dec 2026 07:26:47 -0400
Message-ID: <20261214112647.1442693-3-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214112647.1442693-1-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

hp_callback() blocks the report of the jack that had the event until
ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
callback is registered for both the rear and the front headphone jack,
but the delayed work only unblocks the rear one.  So the first plug
event of the front jack leaves its report blocked for good, and user
space never sees a front headphone being plugged or unplugged, although
the driver itself reads the jack and switches to it.

Unblock both jacks.  Both can be blocked, as a second event within the
500 ms doesn't queue the work again.  Cards without a front headphone
jack have no NID set for it, and snd_hda_jack_tbl_get() returns NULL
then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin keeps its old value.

Tested on that card with v2 of this change in Ubuntu's 7.0.0-48 driver:
the jack controls follow plugging and unplugging on both jacks.  With the
stock driver the front one didn't change in the same steps.  v2 cleared
the flag only if it was set, and is otherwise the same.

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/codecs/ca0132.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index b7c97a0793bc..252e2c14dff4 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -4914,11 +4914,14 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
+	/* hp_callback() blocked the report of the jack that had the event */
 	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack) {
+	if (jack)
 		jack->block_report = 0;
-		snd_hda_jack_report_sync(spec->codec);
-	}
+	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
+	if (jack)
+		jack->block_report = 0;
+	snd_hda_jack_report_sync(spec->codec);
 }
 
 static void ca0132_set_dmic(struct hda_codec *codec, int enable);
-- 
2.56.1

