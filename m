Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889719;
	b=r8f+gjy+2dWNNmc1T/60kAii+XXPhmVa96Tj/Lnz8/SLCow2hSFm/d+TDBWr37io0Ukh
	 j93dyezixQ1y6CWgIvCGFYVaXlXYCoF6gHU0+5mKTTjRISrLo3x1n8+pjN+CGW+uhACjW
	 t2A5Q7YCUJ9yWjxG4O8PbSKIliYvxWPxLQ58vX0We0aNwQ3LjRDVcyXv4I4W5u4CsRwhU
	 h0TSIUCE9rLZ3fcdUY0S3VB2WTionxNB1hBNli6KIiZ0lnQkKvDkbHcKuOHyb1kvumgB+
	 mTXYOwydBjw+sTnNskzP+DglsePiuzAw2gs8Yprf733JDZyoMxi8PeKBai+D3lJugjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
	b=Ho07ON4LdIkqautTxtfZ8usrezYnHbSmE5QzuSnUFrN0aFX9x1aTw9IewHO4vxVshLFz
	 1Mh99DqfR+jnOq2QuZl3vReSEIu91hzyvrFBTM5Crn/d8V4AQPS4Z1fydWgve2p4IYkvV
	 hrpJr0Oy7VlWrTlHTZPhlO2TYJCvnGYtexTdc3zBtA8ea0DpIF1ag1E4K7SygkbyUN4hp
	 KgPcoRHTREcK+Xiuap22ueKSqgES7qJHvLaJQxrEpGt0/XOHqwrn4HJwG8A78pgRhdSve
	 iMYMpzSFhTG+2I6E11ptkBD8kFjHNf2YdabhWwtQB/lhCxOYCggnO5VS+p7NNy85Hzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYn1hK7F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A5F606A684
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A5F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYn1hK7F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso16003908eec.1
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889718; x=1799494518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
        b=rYn1hK7FHtb6TyG+BgAQgmV9AuSVjGuCJA8zyLnwNt8QLjj5D0WxbGrJ7ohek7hlTA
         LG8t3ad8BXllRiIK7DryCy7lcKB6RZEhvLOEoergaGIiBUExAz8LGLu0UbVXacwWzlKN
         mgqDq2kdb/n98l7HprXh+Nzs1pEAAJxVjTlW3w+CQjPYgKUKVkPsq2dDDFkCoRRRNmSz
         pqEOQdqvSUrFf5+A0Q3QPwyvxyfEmikyY7WA9nCcONVAjA++WHd5V1luRfWiqw55RgFU
         0534wxWXzAbQWm9OEBrCQo1IGWxQHG453IvxDZAEdNZfLP1gvFQJ1hjLYgFIO9V+Wiyn
         t3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889719; x=1799494519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
        b=gUOB7sDbTqXRDySJTExlZ3e/BfR6NvGs0hUZEozHgOrhKX4AmaoPe94+bfElzpLtm5
         Pokg84kLJuP0NPj46N3v8LdBt777ObS0Z/qXhzXfb7fG2eF0sNmk4etJhb+rqx/Q4PX4
         M3AUA8PB7WCF+Yt6ptKi0skF+kHGog4YwEmqnnqfQGuCHMF3ReqY4CVanRkYp4qKagxA
         PJ9fRM379nFcdtAB9WGjQi4QvZH988MeTlIEH1CSEQ/RSRKwt2n3nwj0lt3Dhok7wAYU
         NOsmQhgqi/EtW14Nc9Oz6CsaeH8zZxQd96/+tIfmM4bVKmK39+jTmvwxAgsMSgZ/mWn9
         KxxA==
X-Forwarded-Encrypted: i=1; AL+hErFAdaWn9xao+Ne3oZbQsgw6WNDMh7aW4PDN+zJQogGQbnuRDTt63thGT7oWZ65DN3KZViORbcxrVJVbLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHij/4sJX7YyuFdkhOQMtk8g17WMVXl9kI3wjs2Zu5peL/Merz+
	ZV2K8Lqri8sGGRTnkoje1/9ZUPwnWiDUOfB4XDEfe3WpUJtioLodeAtf
X-Gm-Gg: AZFdTZfTnOtNjBBNa69LKbqElrHS0HpyOogNMTZdSxvsj6vh1ZJHbMDXaKD3yJu/2oe
	dX5jKdPssl/EyQ37E2h4kqhouxdTkAaFGTgE6DIkuKWjvr/mAJ/nXfa0QtMLgqkJ7PJpAXmn6d3
	6RpTnW8Y8AKdKqFRmNxkNF1FZst9bCqQ5H6ocht4I0IW0PxGucZmXf/rMV146HYhwVAioPcw5FY
	Bi+kYpEB2CcSaxWUbEArS9Nt+bxWt5P8Ez1edLl1/na50/DmmhmQWsAWUxTpD691Qia9KzMC862
	EUCRvs75XmxSBz6y7Q+YP9Du3bMrVnTQHQTQsmP/dbweCEUnHvPBNTPZ9ICyBSHqNt7x+HX0NPC
	qoavHtXveVvt/zX4uWzsVgG1kXQxf1dG77n8BrCH7y4TypPWNXrNVuiVI3xO/eswrsUsvP9eSUo
	Fc7X/qLYLgL0vHuMD+CasI8CVFECgUCyn4dSFrrAORdh0+oY9+bQT0un+MzbgPE66g7XnpaTruG
	kXn0Gvd7uolIvvnYR+Gt0z7bKPQKXpdoJm2UbZ8RI/PCM0Pxqxtmkhrut800dj+trgJkCaob2Ft
	W+oF7t3YcnL1qWY/II3IITPgFju9zfrdmhnsyFNr3mafGn9PWvBs41GBW7FJc0jfKAQxidu4+Bz
	/4TYPNVukeGRG+Hdv8gIqc/mhwDgJyb3QlvYdakwA2ePvuAlo222ktrF9hvV8/Xk=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr47458326eec.13.1798889718471;
        Sat, 02 Jan 2027 03:35:18 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:18 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH v2 5/5] ASoC: max98927: hold the reset line for 1 ms
Date: Sat,  2 Jan 2027 08:34:54 -0300
Message-ID: <20270102113454.56170-6-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

The driver requests the reset GPIO asserted and releases it right
away, so the pulse only lasts as long as the two GPIO calls. Xiaomi's
GPL driver for the MAX98927 and MAX98937 keeps the line asserted for
1 ms before releasing it. Do the same.

Tested on a MAX98937: the amplifier probes and plays with and without
the delay.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index cc9e87f03..9259d857f 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
@@ -985,6 +986,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	if (max98927->reset_gpio) {
+		/* Hold the part in reset for 1 ms, as the vendor driver does */
+		usleep_range(1000, 2000);
 		gpiod_set_value_cansleep(max98927->reset_gpio, 0);
 		/* Wait for i2c port to be ready */
 		usleep_range(5000, 6000);
-- 
2.43.0

