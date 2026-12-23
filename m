Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993543;
	b=fgttQpyIsD76KRlWCBx5Ajzah+FtJtKdTIFLBCYOJu8TUbOEuyCDUEjgHFVrTPHtD+Ls
	 mONhVdSWgQ+1TtN1fR9mmq/1bg2Q/NK43ToO3j9CjQ8cabsFe4eCCEJkQiLFOfLGdOMpJ
	 6qgsrM8XZzaPSqJHsZ6aOlFS7FybsMPrvMLw/gSAyl9RUb+Ia2rcegUIBjtwgm3hisN14
	 4JkDU0yz5h0mLOFqRy3AkZZqYhQImvL+4JOI2nLd1hxvEBVL5gCK0hJhria0nkwXZoV5P
	 ENg5pGhN6Ds64NdvClZNiYxXUyajB2MCFmSPAG7PtWhDNiDTbk7pdET/RZNWtsM6Lgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ss+Od7BhP7RVCo8wiIjBu9PuGFhuURqvY1DOJRl3HHg=;
	b=3GAdTAhSbUhnt0jq45ldXyN8QyC2NKzKyjV4brqoJlswjbCzY/SAJL0YmAmIDxiEbYt7
	 HPl0qWmwALkGmCC77kesEh6KTwb2qIl0HUFggIRFdkerI4cIu2ljNyT5spzP8/1VjOcTg
	 wNZu5L+wK59IsepWmnHLw1vaoN0aQ8YT/F4/TsTWkLWjsKqF/4Id7B3shy25wKcT3U7+N
	 iUXt0Lyu1Rr+7kz3o585ZrfD2coCDyK3dy2vk8HEW5dUBBeUciLpqLKJhjVbOB/HCAb0c
	 CWhwY7MfjW5E1iOd/F+Ee3+QJaCmzR6/1Y4LOXDsvdNHJCThetMcWCxlFC+PZBg66wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXhZEYuZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C915606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C915606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXhZEYuZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so65416f8f.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993541; x=1798598341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ss+Od7BhP7RVCo8wiIjBu9PuGFhuURqvY1DOJRl3HHg=;
        b=eXhZEYuZMjTfytHJXijhMZ1p63+b2rt+bqnTTRdpDArkamjP18bApmoE6eGBqZwy+o
         UQOi9r1h3dP6vJSo3e7rbVdsYnhrQW3wjDOZJpLJyPwdoc5oRvlP1/hCc2VwR3i+8VX0
         SBjUXcTtuANup/xK0k5wO0p9gMAJC/NemSXPEUbOGHE74/ny1Cf8PDaHYI+oPtGyX9EA
         LR96d+uOChjg3fGFnp4IMtk/bSf108VV4xwyw0bHFvQB+JPZ7zk6TjrjhU0jks5iaifK
         sdm0AT7k3SJBUEC98ksXl7mOQuvnAcxVEqN//dXOTz0LrQEK1rT7v+8+UpzsHoEL9h+q
         KNCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993541; x=1798598341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ss+Od7BhP7RVCo8wiIjBu9PuGFhuURqvY1DOJRl3HHg=;
        b=kX+M09rZiulR6DRTGnvQLxCvCjyqCSx1+BujEH90JZW2bFu2ihR7KZorQPVGsQiCuv
         4o5tccBC3iTiOjTHjDq0VbDpgOJWjv5aM+RJbQaKJnyd320V1xpi9PFiKi6OzP5uLXUV
         TlRd57YLOjnqm+jCnJVUPjAxw9IVo8gsDeiFtGvzOMDiw/9ecRxgDYgc2tIW37H57d9U
         SE+C3dJjHLCT6jomTJX6dHG2uzj3TuSLmcR0zbfJQ9RjRuqOmuiaC5+cC4Hnf85ZgYdG
         95X2gFUrIPLpqPHNp2QThzf7mEq1IEZLLqx4b5NOpTUeyZv7bz+2Fv/8hsh9EFNs3BMn
         qNew==
X-Forwarded-Encrypted: i=1; AL+hErFwpgFlT4hCYSLLAX6CbVZgdBLuinToQ9sbMB/cCKgRywx89P1/ye4f9F2JvwQk/WsFcNFABIWGw9125g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBJwRSh6SGWJ8nnQQ8Hy9sYY7W9KHaByOKSu1h6GuPDUAw2kJT
	lteGxYyFHiZpEob8PmiCy4W0p231Ua9h7pXgZy2FcQvC0Zf44lUkqrkp
X-Gm-Gg: AZFdTZfhMX3yHabKhrekLS/Ctlt+oJDoxm4tnLwFHiGZNIRNfJiAI+8nQWBSRPDVLdP
	a2ZN0pTDp0RUJZz/10eU083isgY0nj4VShGQSeQ2VJ7mMNNlAtzoYOO5mlOxJGG16rG+8KQIhzU
	qy3n+JEXqI/nMGVJL73LsaZ/clgepwofibKadbsUE9gGw12w1ot4FtctUI/dUv6bNR4PrCyAwc5
	YeYsKAo8wmWUn4FTh2Q+g5Vbiqk0U9Z8R8AU7gA+OO490CYhi0FzwXpXuDd5Ta+KWHQ+EOZZ/WM
	nuAP276LiFftIy5ZZOmMsNlezo1GQQIZ6DXWV8fTcw3fC/A6QwM4R6BNLwdrgCslaTc9wfYHltD
	4p/6MZc40g/NxVWuKRmomfQB+7WVHntFsb+etfS0fk89+5WhAHblefyLYG84IeM5Kphcu0o8kkj
	034Ag76cUCr23THjYJMNGaWdY9EnC57Daiavpj69HFqfrj1DSMemHwq3ckUhOGzZSlOEC4hj/NZ
	HqHTMv67y05aG5WGGYxIm8uqtEj1MQ/bsFpozEjvul1saIyD3/1IDByb0yhE1luNjPBrrJgL/zg
	x6GAehfEajwC6VP+POfKdpTd9LdzvjGJeFzB3V0HrLLJG7x8IBm2pgxgj6hRVE/uBjSA56gUfTj
	8UJjjGKIcgJmyv1u5ile1HKnNKwTDx6O44EY=
X-Received: by 2002:a05:600c:e543:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bdcf85bd3amr56485585e9.2.1797993540749;
        Tue, 22 Dec 2026 18:39:00 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:6d02:8ddc:e96a:9155:e51d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm107182315e9.0.2026.12.22.18.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:39:00 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com
Subject: [PATCH 0/4] ASoC: ts3a227e: Recover headset buttons and sequence microphone bias
Date: Wed, 23 Dec 2026 03:38:37 +0100
Message-ID: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

This series addresses failed jack state reads and lost or incorrect
headset button events on systems using the TS3A227E.

Patches 1 and 2 can be applied independently of the bias changes.
Patches 3 and 4 let the machine driver request microphone bias
through the supplying codec and specify the settling time.

On a Lenovo Yoga Book YB1-X91L running a local Linux v7.4 build,
the RT5677 entered its suspend callback with a headset attached.
The driver disabled key detection before MICBIAS1 powered down.
On resume it waited for MICBIAS1 before enabling detection.
The machine driver specifies the 50 ms interval tested on this board.

The test used local platform and camera prerequisites. With the
original 2.8 V switch reference, one headset generated a spurious
volume-down interrupt about 80 ms after key detection was enabled
on two resumes. A separate board change selects 2.7 V to match
the codec setting. This series leaves the reference and debounce
settings alone.

With the 2.7 V board property, play/pause worked before and after
s2idle with a JBL headset, after replacing it with a Blukar during
s2idle and after resuming again with the Blukar in place. There
were no extra key events in that run. Only the X91L was tested.

The codec stays active while awake with a headset connected. The
battery trials on an earlier revision were order dependent and
do not establish a power cost for this series.

Validation included W=1 x86, arm and arm64 builds of the shared
driver, x86 builds of the machine driver and Sparse on x86.
A Linux v7.4 QEMU guest exercised ASoC suspend and resume with
mock hardware. Register failures were injected in software.
Persistent read failures can require another jack event to recover.

OpenAI Codex assisted with trace analysis, code, test harnesses
and patch descriptions during the headset investigation.

Maurizio Casciano (4):
  ASoC: ts3a227e: Check accessory reads before reporting jack state
  ASoC: ts3a227e: Restore button detection after a headset swap
  ASoC: ts3a227e: Allow a codec to supply bias for headset buttons
  ASoC: Intel: cht_rt5677: Power MICBIAS1 for headset buttons

 sound/soc/codecs/ts3a227e.c         | 250 ++++++++++++++++++++++++----
 sound/soc/codecs/ts3a227e.h         |   4 +
 sound/soc/intel/boards/cht_rt5677.c |  11 +-
 3 files changed, 232 insertions(+), 33 deletions(-)

base-commit: fb77217c25b3dac0d19830c2841c17f2b5287e2a

With Best Regards,
Maurizio Casciano
