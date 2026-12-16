Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429930;
	b=HbuNB0Wo3a3SAeTlE47pzzz+SVDIAidBMIcWbZvFBe8fuMnlihLwQsFLp2r1QrPfBq+3
	 HJnZ0mKpRHXSggHuj9ywEl8B71uqKKlTwVaU6/U8cJuv9XS196TxrIbqbsEwMJ9RNmb0S
	 0OdRAIut3fWfZfUkKpGzdq5uWj4M9Fu0DVeb7MymuXW+Xl9eKIk3aWni0217qMvQMq5vj
	 3ewZRjKcKVALJSMtYqs2DoHdLyPJgDgCK1PDMvwyrUQN+np4igSfve6SSICC02Xpq5VSA
	 axygT8hLAruLZunfL788THCEWcorc/oP5lclkVark8YeKVFde2R9ogZgzicgiQ/ihrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
	b=vHvu7TIsTnRqOjmwAwJpst80WkQ15KqRJxxQJIiQ1LNWDlslXFYo0HIKnTuHdcaWomd4
	 qhOjpCSOiyR6UNZnZIfZQS+ghdIdSWEAvjDeAfAUHHm0P6/qwmnrGvvIwJ8fPl2sBEXDo
	 zC22pr9mB1G5iH66tI1BweHYj8NjyKtOG5H/qVlVERrzWOPjdZVrKLLRvywzyITliwODX
	 OZETewju5jqpbcgX/50niDKqFW8F5v4jx27C23gDnkpYAtyB+t5UWrutAgOPhSPEZsraE
	 sQSo46MHy2y1ADBTHx/xh5dbE6TrIjGPurpSdR5BSadrJmVNntvVJHTrMmxgRPN9iHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHSKrtDn;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FEF606A33E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FEF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHSKrtDn
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86103aaac12so38113a34.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429929; x=1798034729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=aHSKrtDnB4d7Mz/+WohW7VbvQUBO74obRs4ZISAWtchAv0xjZwGevHtvrnZE65OM1a
         uAf2kp2z4ZLO+iExbsvT0O0x7wpSnlsiF9IMxKUorwFldG+hr8BKMWLGwJFUC7vMCPE3
         h3UE/ADXRwJoNxiYdEXo1la5+UjN9TooV6zX44iLDrKfloGejrsqMivCipaxwOMgrxsg
         VLj456xBfMM8NRphzi0MaTxnnnEnn4GzT6dWeOohdSt3nWIdJKFSv6bMuqzEomYyL/1U
         mKwVPNR/VM7ceonuDZ1eQrEoV028ojXQn1A5RKllJFmJTagfah7uepv6dleTqqHrwT4x
         dUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429929; x=1798034729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=zUXiSlvCLaNJIblbI0z1L0/s1NFNGfZY493zDE1kJ/c9hBQKi9Q+T5JyoeyxgGeVWv
         AJc5wrvCM64vYtqlZGjvyMsybT7YE2ZIq1KL+Zsmmmcbsk1RpVk4bA/K3Vj202TgHezs
         YNdLMUVTRzBamjMxTsK93eJ/bYPtW1yLoqdVP3qkA8+OajlSY2h/emAtXtp+AVRnbBw4
         8qR1yI/lJmVSF8SzC0JAz9dHkndhlHpgq0ntJ5fBM65YjqSs4goOIzwGnYeNrdbe8rDy
         vr+VAehfsaLqW76+FDQiKD9r5T29bN+9oTC5FZhFA1LFTycoaEtm741J43/xmWk0lmrk
         gxUg==
X-Forwarded-Encrypted: i=1; AL+hErGz+ZL5IYUcWmaxpskuWoQ+1y6QAXwzCwXQGFQB2fZ2K7Y8V5jEoKO8M3UjmW3dSVfPY7RlWKVou6KI2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4kCtJublrK9RzhH/gZmOEnJFHEMzco9jLGTQFTMVeq158FF39
	ZfWWrVpF3BRpsuya5dNP+xdVMNAqYTGThELydndQpY6Bq2m890nfW5yi
X-Gm-Gg: AZFdTZfv0jaYxXk1mLIvKCVjfTr2qhX4UuShoqzX6RmZW/UuhfcTgGPgiQnoMFhN8dg
	cHVG8JTmDyASVeHZ5Q+sI4RS3ygLjrQXIyWA5D/kBnFowzSwG3lS8vpv5Jonvo3Z/Lq87XxgWBZ
	991NXOxce0IusmY52hd7abTkaV3F2q3rapasHBF9wIlJkVXuMQ8knTh7qDqvlqQtqDmTaR4OtZn
	wMgSgbMpgAmGB/hg4Ejqt9ehqzLhM6Apkjj7ELmRkfzYTNa0/xxZiQgS/2OotoQW7xdyuCa/NE9
	ISetnSXFRlwFe5nzOgBermpIpy9DI3RuvXD3YKtom3p7sUhfrwFj04C/gXYnXYUP8qZ4TBA0vyl
	VFJiAauRbnwWbrsIeopjJD3Bl3vaQhx1MvqXIj/On0I3xFMUvx+aZOyOZiiyK3x/WS7uNsp6yAM
	PRJQUEle2tgneiZ0EJM964OwK5ZtUJcphrHKIPZFE5FDadZOER4aDPJAHxoZMixvR+dqCiDqpOw
	nZNOtfo/JxZv/WXWmufSu+mxpj3q3WAtl3Kv+MFfULoY7rfbXPjYi0JYeuXiLogwr8dHCXk1MVj
	94p5lYT5aaQhZutM2XqInkH1WD+jYJ7lyd25Y1L52BkHRxDd1oPa7MfgxxfsltkX34E=
X-Received: by 2002:a05:6830:6ea2:b0:861:5d56:bd27 with SMTP id 46e09a7af769-86627fe9942mr63403a34.7.1797429928902;
        Wed, 16 Dec 2026 06:05:28 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:28 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 02/22] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Wed, 16 Dec 2026 08:04:49 -0600
Message-ID: <20261216140510.908450-3-mrwillporter@gmail.com>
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

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

