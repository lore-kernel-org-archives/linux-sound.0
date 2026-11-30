Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010486;
	b=Mf+dAUH85I4rKKzdkB8Mx5w0sh5SHv8deDXHqOE46D/d8hwkG4vkEsxvMAdTGlKHEwXY
	 p44wzP/VYJ5txUU9GwXtcXOAACLhMXzCMjoM+CWswzzJJxstesfR049STaXtvLc7I+E0U
	 155Ct8Rqs9alXxwsSp5uluUIRYslbLbY1SHs/Op6p4Yr21l66W9YUI+gf4WM1toy5JSkn
	 AtzDA7uOkWHFYFLU7+5Sq/cyfEhWGbBAkIRd2Hh1TzlXkhnQffiEi0DucGv0wL7UbzueS
	 3MVb3NgrQhBHGraLnNv+iTS/36jGd8xHacbrAy3QmVUBHX3T7cVCO7rQGxTVK0OkhaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
	b=3yyRlQq4O/1Yg4f7FM+O02lwYXZRO7b7J8BQX/ga8WRnbCTo/YywVVY4zdpTWF7imtA6
	 62n/2TaVd0AHJ3/KSyytyK7rEvFnIfqhQlMdxq/azn2EH/J6+VKPZeVDWGX9+C4ALzPJP
	 Da0cwpG3MgiYr1wp8Jc1VRBN3SmcepTEV+hmV911p6fbug3YWdu5K03tRk7yR55Fcm1fo
	 v7+6y9tORGgPvmQ33+Q4twWaCm1YcYNALgFnAoClhXPbB83gq500s5Of2us9pXE/CqwOm
	 UwezVwRnIhVugwWDZ9oCYjgrzFv1KWTMa2toiyHfFEAp77mXZOfpSH5s3rRWHtpUhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHBx5uNg;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366DE606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 03:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366DE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHBx5uNg
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1314248b3a.3
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 19:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010485; x=1796615285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
        b=OHBx5uNgiXg5tJigVpYfI1BggwEpZ0tBpzXLi/bkG356VoW4oj0fmP2LsP7Hzl0Og1
         2i3up53tp6+PwJgi3fTOxELo/6vBJIh+2Ji9okpHlzgm1SqyNlN8iug6VTKWx7Wmr/Un
         4grVzzjw8gTaRFTT6k0tVS1AGe7ay0SPhDhtIbTz85x6/RPsg2HPVhbXIN74XZ1cUbrw
         wPRQY+oezFksy7zWEorGF4pjW0cP4X9Qfnz/5blCjrCQFhpYxPDo2nJp8HOzgLMMc0jB
         xZvjEkMPPv4elpB26vH3UgNtNgtN7SEMXLXrKKlnz2z4b+b+J87oSwEPSBK7n/Imck8J
         641Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010485; x=1796615285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
        b=RqaIAAHWgBMS8r2JhPKozOhdlho6yGcJ+IKwl7L/StlOIW+gK1OE3uwDV1SXtXqh4/
         9vBBHOAeQJbYD18EQifbcBb0rH3fywAQWxaBhsM4XxwAunfzGyxPhc2OcQgUBmKfXQIR
         VOLoJENxfemfcOJ6JyyHyq/zfMQT2fYl9PFftRnmImN0zYMmWucux5SdaNq5OuwKK5iS
         OHe4RnLcg/urtgN8/wMNMT9B9dFfeDNI2asBvv7+X3NMLzQNwMhPZgkhBKYhvHm3Hg8t
         p7yxnE38UvYGDfZKQ9k9ssy30ES5UkFcymKo5KtmhxyqUc/DyhR+JRaTCNwxbky3k6Ps
         7Dag==
X-Forwarded-Encrypted: i=1; AL+hErFw0IljBaqDLFFCdF42nwOeksTeXpW+Svuyt57FwsKCfjJGJqnz/LmJwRoGavfwoaUyZ36dfE9rAjuhGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wURmy0f2agLjRAquw1EY5J0M1S5xXkRSm5uXkCy7IiOK3enL1
	h1e+lwgS1Mxm0FhC4zXNIk15x3mQZbRXH1k5HHkMujLoNp1siDNvpaHO
X-Gm-Gg: AZFdTZdnq1cXHrABpQZUobKDAplLa805GZPZyYL1o4xhl9qU7q5/ajcAci9KGXjj6BN
	Nr7fI1bBf4FyfibK7Yb/D6pO9Y1SUSdAD9enanSZOivF2pGPdRqPv3OJcwpcq7pWPMPoScn/FQY
	H981Q5IZsMq9MVMm3NSyiAWbXSlBSaDrQf9BoVvRHhLZiVn25PSzpPUeH1DlDNrRFVmY50CdgMx
	k1qi9CiOqiGFEw2DBxbn9eSs76WByNKZxLJS/P9Y0eYECq58n3GL6b/kOg50xelGNmMA293cwf1
	EW9ofrbGgl5+LnENRD6+k+C9u+eMK9BPsUHB8ovA6sTn5tV4QltPBJZPExqKbhCMH7jhxOmJX1B
	1/hZjJhNlV0Y8cVIBMc6gjmOP4QvaoZ+T7frqmzOS53MU0SH2UWnRnTfd3RAcvRZIFrMS+nyiQF
	QQszRKcKTnDVeqdS2Rbx/kyfO+++57DzHiooU2Stk8GVrslykGdj+QczSnNc/fRK8py+L1hw/MQ
	cUvMRDJhhIDF2SZAGHO6DnDl4846Ze6YRLjwAWQGp6T2aRRgJc4U+7zgVpBmyj6znqPerCTt2B+
	DHWXXzKslN1imvAxZ2gtE8aBgq77DC4ybDcL2TAlGjLi9jY/suLfwJoxwQjUWKowX0+d7Ml4jpx
	ZEEhcV0qIJUgSJSfX75nCLuJFLUJI
X-Received: by 2002:a05:6a00:2341:b0:88b:9eca:951a with SMTP id d2e1a72fcca58-8c8792bf466mr30627537b3a.1.1796010485322;
        Sun, 29 Nov 2026 19:48:05 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm14602129b3a.24.2026.11.29.19.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:04 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: hdmi-codec: ELD fixes for unplug and hotplug races
Date: Mon, 30 Nov 2026 11:47:58 +0800
Message-ID: <20261130034800.824934-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

Two fixes for how hdmi-codec handles the ELD across hotplug.

Patch 1 is v2 of "ASoC: hdmi-codec: Clear the parsed ELD on unplug".
Patch 2 was sent separately as "ASoC: hdmi-codec: Hold the lock while
the ELD is updated or read" and depends on patch 1, so they are now
sent together.

Changes in v2:
- Patch 1: clear the ELD before reporting the unplug, as Mark
  suggested, so userspace can't read the old ELD after the event.
- Patch 2: rebased on the new patch 1. The unplug path now clears the
  ELD under the lock and reports the jack after dropping it.
- Use my full name in Signed-off-by.

v1 of patch 1:
https://lore.kernel.org/all/20261126103757.655758-1-rongh7426@gmail.com/
v1 of patch 2:
https://lore.kernel.org/all/20261129083329.786322-1-rongh7426@gmail.com/

Lin Tzu Yang (2):
  ASoC: hdmi-codec: Clear the parsed ELD on unplug
  ASoC: hdmi-codec: Hold the lock while the ELD is updated or read

 sound/soc/codecs/hdmi-codec.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.51.1.windows.1

