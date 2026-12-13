Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138262;
	b=iMh6TBE5wbimMoVWCYBzJ9niJaIha2MfTJjDGPyGDdymPCu4mAvaeD4Ta1rXv7p/tZuJ
	 POQiAIzN9+zEpLxG3RM0c3pBm8PTlaEmcIbPpXJzoc9IlA1bFU5rKzABdET7HI+qgIiVl
	 iV3e4AvxVDLrl5e7b5Dp1eE5C0Oa2rQsvD0kztWlymNFJuch9KaKAO9vhWENf8sskkyHd
	 2kyWNbD5AFt9ERzaTWkRLgjqm4cLRvI7QEEVjklJaclc2ujHeTTEQVSjjnjOa3SM/XEgG
	 rb4uAEqWdgUtpVhJxGEM9dxJN0/1gVq9d1QTjA281Yrflv+Ids2eeqFfzDXpPpZauhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
	b=H2TnzzUstK5kSx3HovsE5S4Z77N1u2n6qqyn6RWzD5nvgZh5xL+SE1ZGNrOAFkP0eaqM
	 R8HR4lskFyUenBxGgNRQ+ZC0pF3dLBLjs+MW9SYbkJgo3a4+XW0OYonPDJf/FkF008wPC
	 yOK4goOZvM8fWQMBY4w4QaxZ5P8OpEwgtaYssBf7cdeYw8PKVxnnKOE97gqSkDS7FPbs1
	 M7eBihWDDnK/txMV8NSsyaB/FiyEB3mEmYZUzDku5rFlRnz9UszDtQACtLQNUN8PwJaA9
	 I4IDm8dD8JkBuf/QOwGDnwQxAY7LX/wY/nkjkuHIaPJ2ZwaOvdKxdGuVqHVPrNWzEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBETtsOX;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E9E606A682
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E9E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBETtsOX
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71bb0f27587so1527061eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138261; x=1797743061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=YBETtsOXNmnFQXw6fnH//DoGiBgPJYSfbM3vnUqrLT/A4hAbxngvNjoc+OOzEyfafm
         nl+HcmGEnN/uZqSCE8LT09zmYv4ISa5D0AKVi6HMFqUr5iOwvUZ1lXq2YzFwoJLqDrrM
         snrUte5L8kqsnxezfsjohfbOuu33F6RkXp6nhUq62ftMkyuRoMwlqpQKmYv6xQ6TjhuY
         5qMqpKbw3sKb1Qkdu/YFD5TIGUVgwYacN5DTIqBk94WojnCa9e3fQYbmaV7azNwSFjpU
         a8TZu8QkJ6lFMnLw0MDw6ICx+gMPoqqi6zF0sIgar5d/wegMOLyBHid9Nu4mwV5+sS15
         tGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138261; x=1797743061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YRPk1LshFM6YHSfes+QQ2QQ+c8mFrE21egwmtF5K28=;
        b=GMyrqp3zjDu3mv3COB00eWMupmqlk11sfXgYz5eOro3nSlspp7wJOoVr0ngiV2y1Xw
         BbtVU+dNfh6ttphCbe0xHO6U9wjnmxbsHyaCwHV76DY+NoxkPiKcYzOptj5Ht9eVc3e1
         JnLdoUMktARQFdPo3Y9QByE/xn3jiP16ZWlSyZ1288Py53Jxi3QoBHUeHfotu911C96O
         chz4TyUfG0zicV5bEWsHsrcsGfz9nF1M08qz4dTTUx8pOhlB46GnspAToMYPm3c5/4rN
         +WQ7RYXNHi4sdIcSs0F6w4v++rf39bV37myXhuIi0O+AdV8TcR2F2MA/OuGv/zKEOhbL
         COTw==
X-Forwarded-Encrypted: i=1; AL+hErFJ9ZmkvJUe0XapNM+mWT2N97MuvA9+rlVZEAMUJhO25K4rqG4i4UM73P4nIAZM1TXsMBp57SkLlvrhTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DsZc7Bjj2eea/MasOJwQZrBIfRz4PTwaFnxBhrpM0UA1oJjQ4
	nFDAko9C0+h9uefNAuiZyveY8S2FCkFm6KL7F4cGPLqpZDp4qO1lpazD4HcxEKU/cok=
X-Gm-Gg: AZFdTZdJ0X6t3ZWd9ywtd6SIl3M3X8lGRI8sEmOI4ljWfOWPbgNS1ibcfdFYUBqe8bu
	QtBjoEBmKhDTSjyhuQcCgw5kLgAMpv+3dv1V4K43gkrEuVU906gZwob2DynTWhuu/97j6LnMtXH
	D0KdwTpuw9ZWIHgHh1+Pb/FPW2Kvh0Cqv2wSnnj8ygGU/JrYbAaVoeih0F9K8LJXnp31qYyteaS
	sMjRJztysrb/rahHaNpfzfVe62OlCZOODYwvfzxh33cHOwqQKyyIfSTe6I8/3Kzc2SYfxPL2fe5
	20+qFqUUE02dX284QEHJrFJSxFEhkwfsEF1+T2AtI1YWep37k+xrEYb56MCzmUuiqXZvdB42D/v
	ArZWdV7i/RUqwfKSMGxfM4G+Z0hhZhvQlOV6ib35/TwGljy2DdgymcYsN5vmzx6b6pFYVxErEB3
	hi72Hb/Kl+2sbL6qwLUrEyjk9rZGNtA6z4D9rvzq0vaMxsYJXL0rekzvf0ky6UZdLpoH7d6lWgb
	WK+iWpO1agGxgd/ctJSkMofzDob4tGtABlsYuoZVQXm0LHfdvjI3sR+n2qejGB4R9UCxW6LKzzf
	YY/RS6dLXafeX/U0zjGFPXICmhUH7/Co0iQN4S5VPbpYTA==
X-Received: by 2002:a05:6820:1505:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-71c623d1914mr2518677eaf.62.1797138260904;
        Sat, 12 Dec 2026 21:04:20 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:19 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 11/22] ALSA: mixer_audient: Add integer range checks
Date: Sat, 12 Dec 2026 23:03:23 -0600
Message-ID: <20261213050334.4145299-12-mrwillporter@gmail.com>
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

