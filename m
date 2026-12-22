Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944466;
	b=P8nghXY38ERqYpcSz7hSBz18lm2h0HYvBQaHTYhkFBElogiNDjk55+gzs7cvrq3rQMjS
	 evfycW1HuOV6uIwwNU4H4l+LGviZwRMySwvr9iKSruTDUEDzS+Ud0RKJiUgxENH25nfRL
	 ESAp0jpQONBRQT/8QY6YltringafeXgLEWZBt5eLW2MhOzCcvn0MMaGkBqOc4imO1p5VP
	 5Ik3WmyVgoOqQU/2/icsjkw5O/D1paB1SdqufmJJdB2jIcEnfCFJaOW8Cb4lfFi9pAldH
	 4KcuSXQQibyH6k3HQEWsC5E4aL849OkEfpOPnJvO1Bq5pEkZZKRNXAUnhMInRiCWMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
	b=4wdwQSHTqRKI+w42E65QcLeeRHtpBQYA20yR2VeVEcsF2y+eAa4hCkQZp84+XKbR1CPc
	 o6kEtmtv2FEMKgovQ5Sb3IjEPbZDF4bK9NqM/ngU4meMZQqUj2dLCreDGvHzyaSmfhJEK
	 fV+C6kvmsNc9rU2Zs8ravP5/OrXhXmS6mI+dNYrKI9nmRN6wJMEQ+ddXgZByGGDdsVuIs
	 VDneTdb8GT/S+Ad+ErLll9H1TWKV2lYCP/Ked41DEjt+Vh3btad2jLgQxffExx/jT3PKE
	 y5RVmnUraQjaMSEuqf2ftFcnYjv2+vZuY//BVOh3t951g4GZE/1ukGwfMOkrMyu0NOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D2F606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 13:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so1603208eec.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 05:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944465; x=1798549265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=dhEnExLMmV1S+dQNweapLBUtjJlU87aSWNWDGkBltaWS8ePegW13IyCe+WM/7U7KN1
         hILd3ZyYvZVY0pZozZClTIZt8pYPgzaUIybvrZSO1RY7SG3d6NzO50cCgSvD6naYCi5Q
         +GOCmsm/PGLqvInZ/VD/NxgPGQeE3hslNbZZhso9Ipb29SdRdiKruz/f1XC8n+NYKxDj
         OOf8CuohfQKY0zeYZBfxNADtP6bp/gAQAeFYDQlhEZ7W7DTSe5PjvQGAulG4IA2dKL13
         OxuKRdV7JlGZ9WansXujjH0q9SBeQsHMW9B5pw/NXwjvCpsyiX4cOvBenZC8jTeS8yNj
         HYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944465; x=1798549265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=Z/wN5p/fUPm8AjCptDjbvc+H0Y08XoQ+3yhe+yKYSzQ9i7FB3bIkUIxt2DOVijelmi
         4Baa6tQK5snF5QP0/2/Pe4lWR6E8VlqKBFGvPivbv8lqPuHWHarlhKguAv5zI9CAh1lI
         Ho+Zbd5nLK++rzIENFTEpyOR7b4ZigmuA4H9p0dekdOR6teYU5nJEIi4CcWLSJNBqIy3
         X7Asj38Q/AQcZNn7l6oJ3fX/5sBOIXWudlA7h7byoNokjbIphUjItNXoITG7uhvmgoeY
         HjGRo9fL3MlqTn0MJ2xMvPsEg+ITQepW3NF+b/eEK/8qNqipQ6nNIGaDDqQcGr4MH4jr
         ELdw==
X-Forwarded-Encrypted: i=1; AL+hErH9JxJ4wmY1znfFNmGvGgCLpWXovZ8miPAOrNEMJYndSqnh5Vn4jJBQPuUwLjnR63y4G21IF0dvihj0Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1iMr7iN7e27H50U0MKE7kcBfT612s7+ecArCT7wxnOyF2gWTr
	Nj8+JoM/fBqlX8PH0GvUBw1DvbQpr+mGP736q8lTHxpIiodgR3G8SOI=
X-Gm-Gg: AZFdTZfKxgKKWOJQieU7JhuGy//CNRcch1EPxeDX+yZHqJv+VuOLJ5alQVit+UdGX+f
	IWf0ijudtlwgG+Kl2S5rM0rlC4uqV938qsHgU9r3vG37gJbLiF91DEBYQikcd3KqxlwgjTdyxEI
	JW+ASGzu3xaHgC5mFxoGGu0eoBWqJMY8HoD/8VGx1pUQbIPQ+Pmp2/agYNhotGO7D0bVmrc55pU
	8aCbD87BQEgJxzVo/+w/ak0yL/uNiCy4ukFydzqlWdJ7xVj8tuupzJneDA6PdX9QDy+UaKJd6FY
	aa9fO/5OmFFLe5PIAjlUbMnsxbQYCFNnKYoKu31yUbiYiR2fOAEpfSkn1kG4f6hVd60CliZdM03
	c1x75YXAXGizsq4pJgEU+CAoWN45WKgKSrxbnRomptEnoYluTIdiif5xN01heOoUv73rpkJf3Fh
	IimVQxH6nRNGjGJ1LjbkzV5NCajSFG99QS2XQDJyU7l5y32Kd56QPak/lDPOUSEVSMerJcyzGeh
	FA8zrWwDKTqlqP+Kd8GOLs+SPTmzfsKuy5/MwIIlSHuFsitUhz2zcjHHwBH178X0mH24qcwoWI9
	DigBiDvyiALO3NHhjPg9r68VSBW3HWzx/H5Xr8ukVkiO0Y+TElWFvsoO4BiYRgn7JJlC69vMQlG
	zNBketPEc+HdT2A==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr2802279eec.27.1797944464941;
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm33193012eec.27.2026.12.22.05.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: rt5670: Clear the jack GPIO descriptor after freeing it
Date: Tue, 22 Dec 2026 21:00:59 +0800
Message-ID: <rc-900-20261201-vc-375-a6da6f765537@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rt5670_remove() frees the headset GPIO with snd_soc_jack_free_gpios()
but leaves rt5670->hp_gpio.desc set, and the private data lives as long
as the codec's I2C device. After a card unbind/bind,
snd_soc_jack_add_gpios() therefore takes the stale pointer as a
caller-supplied descriptor and does not request the GPIO, while every
later card unbind puts it again. When the card is unregistered through
devres (unbinding the cht-bsw-rt5672 device or unloading its module),
the jack's devres entry, which snd_soc_jack_free_gpios() cannot remove
at that point, also runs after rt5670_remove() and puts the same
descriptor once more. Each extra put drops a gpio_device and provider
module reference that this driver does not hold.

Clear hp_gpio.desc after freeing it, so that the next card bind requests
the GPIO again and the later devres pass has nothing to put, as
simple_util_remove_jack() does for the generic cards.

Fixes: e616d2eba6d1 ("ASoC: jack - add_gpiods accepts filled descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_ALL_CODECS=m CONFIG_SND_SOC_RT5670=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding the cht-bsw-rt5672 device (a single unbind already puts the GPIO twice), or unbinding/rebinding the card twice through a component while snd-soc-rt5670 stays bound; Cherry Trail/Braswell/Bay Trail CR devices with an RT5672 codec; only root controls it.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/codecs/rt5670.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..17484b4f0fdf 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -2761,6 +2761,7 @@ static void rt5670_remove(struct snd_soc_component *component)
 
 	regmap_write(rt5670->regmap, RT5670_RESET, 0);
 	snd_soc_jack_free_gpios(rt5670->jack, 1, &rt5670->hp_gpio);
+	rt5670->hp_gpio.desc = NULL;
 }
 
 #ifdef CONFIG_PM

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
