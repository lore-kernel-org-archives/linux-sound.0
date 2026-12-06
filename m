Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552153;
	b=hiO+q5EZjWraGAbNIfyYC/0A2cgFT0QNiJEZgOTvynGOcQGNqf5vJUoJkdKAaMpoee8l
	 0EuaexUdpUvETakxJjMA1nX/K5XYhgy1VVvlUn9Q91j1lkqdygMzEKOCe9s8D2daNShOC
	 Dg17oAeEVg/QWwRWffV21sbXcNxKLD2n50s5cgHjoArbGG1AwTAFCdnoM8oyFd2+4xBuY
	 tJ5/sBLy2avN0ruQmlnsjDy7KxgJV2YNQ1kVdKn6yqYzFvSnZf7qAwIGCsWI2LntYaoXi
	 Uf6Jpceql4oBWKmAFvrIxVTPHZa3aXz8kd4+/53uf5Xi//tL0v7LqMepZO8+RGUVldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
	b=aUv7bwos4MUb6ulXGmUigxshrg1gpsBWAwUWJ97xZuQ2H9TZODaPrpq2x02Tu2E5Ah/P
	 oH3J2zyWlLKjiQeQQjDH2y8dCLr3pfjfw3UJOG6P7UedIuAxpjQgsumA3rjQTgKuN+Zaa
	 JMus3WAB6z7Qp3xSItrqhsCIj/fXFZDZTnR/De6GF+qdkI/s7CxoBp2HIP61bP+qXh8Ki
	 fABNsJEOdqKuzhsaMuRa+Sz19RDuBwbOk6d4WtBTCGjwJbGRPlh0WS5gvvHKPbbXBqyYh
	 baHsn121aEJtZ8vNi8NHDa3LA+gWrUsaB5ZwUXf5q6Q7Le2LWSO5ydjiRvjb5OXP7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTJOYjne;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14969606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14969606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTJOYjne
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so41268eec.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 02:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552152; x=1797156952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
        b=fTJOYjneU/JkVj0x9jyVzggFox3xbG9qi9r07gWDeq17YnQy/zshNSIc720KcUDI1y
         faQjOHvH+nqDQQ8iUlCv9WcfCodh7wo/JC6NrLUM1jImixARshJg8skozedlu3uNi8JS
         xQkgbRw/fLAc3sBrorLIXVkxO/ASpvOJ9rFYglJ3KrarUOVyPsf+HaXvK57ucoN4VxOT
         FYyiyOHnZ6z7ODntmGQYqZkxlcCIlKUoPqp58VAFdlO9ZnOzA+RuET8G/r/6WZj80fgQ
         ASAA/yaJ44DK2Clof1LvmzK72LUeCAP5oJ4mJvIS1dza72+o2XyfdRkiYlpze0Ao2hVs
         D9Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552152; x=1797156952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8TJ6GZtXe6Aiw049eUd46ZkcMpuY5B8at80R3/ASM=;
        b=x89tJkT3jjEb5ZcR9Si07PRP0FhKgQOiHZ724YlmiPU7FqS4b6VhTxvvB6QDHjaEAt
         JAUqm7HmVhblZKO06arkfuH7XsOOUTj3JqT5vGt10HJJctC11Mu26jcsqaMJRuuaCmn6
         ieDyuUpTzx+zTLoHn2F5/BYmCIa0sb+4AYWHDHUAV0Bnu4jEoU2S88A2+5wsTmAJcK6I
         /LDs4YO0rGNW4GrWvmbFfuB4GPnVLf+BqJcdjpjukzCpdHvYe7GNPlGKIrgIky/wEfvT
         bYrGEifN2nKGnZMdtk7rvjV+dIqzLQrammNvtlxWaRp2DH4wOzHIoLyl3u4seiyXKRry
         0CFg==
X-Gm-Message-State: APuU4Z/nDBs2N6AVnhj7TNuKRy027K2Vm4f6tSweSZAs3JViTnn2pAEP
	IMsO1VfhNttFGY7cGDXVc3b3o0BkrtAIZke75joAnPfzr20U/iOvyG+5
X-Gm-Gg: AZFdTZejLV16Lp5bx91ZehPL0Q7qy0fnr3nreigc13/FYu4ijXqKjhLknavC2c0DJB5
	hlI7YkCqJUk2ck8Gg+7IKw5A31P91dJ1u1RN3DQ2B4qBEiHyVRZz3WyAlnbFEDFsSpNPxWAHFHQ
	ib7+B+H/ym4NmkN3lGQ7kTxN9XwMri2OPDRGPZMcl050E3ii4e6WZRu1DwDcaOYwQ4gnAYJr1kq
	F1O7iF2zGPJ7j8SgtCD/ZZSIEUnvodT3e8aFNQniNgyUGDmhcCf0BfT3ESO7yUugImthiNgJJTL
	S0INZ2DsYRKwBbNETa8lxA/WeefYUrz0bg+OROtbIIGjZu9F9Lujiivxu6f2refsSB0Ktlsm56/
	cj/3wiqURjBuF/NR5BJ8DAj/LCYTLtMojwF7PwAj2zv+37AOqd8qVjFEpQR+/Fc2QAQZjp4vdOl
	4jgyaGnYTvSjjxBBGutBF562/znt7E1SMMHBG01jrtjoa2R1OQAhF6LWDiOQGXuKobs7mYfeZqm
	yNQJV3bsy+Y9XrmrFBtaSOAkN7xOEautUAlq446rYU3Y2wY2x5tUbcq+fBFsLMblLz0vTn0jSIB
	NQ87Uq4ZIqwe+R4dt1+O4KuvOg1m8p0/o5hXhRPVFlT/tEmxdQ==
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr7456599eec.6.1796552151993;
        Sun, 06 Dec 2026 02:15:51 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm30478730eec.23.2026.12.06.02.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:15:51 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 10:15:00 +0000
Message-ID: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The PPCTL register is a 32-bit register, but
snd_hdac_ext_stream_decouple_locked() currently uses readw()
to read it.

This reads only the lower 16 bits of the register. As a
result, PROCEN bits above bit 15 cannot be detected, causing
the function to incorrectly determine the stream decoupling
state on hardware that implements these bits.

Use readl() instead of readw() to read the full 32-bit
PPCTL register. This allows the function to correctly check
all implemented PROCEN bits across supported hardware
generations.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/ext/stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/core/ext/stream.c b/sound/hda/core/ext/stream.c
index 1f96e0484660..23fe9291c04d 100644
--- a/sound/hda/core/ext/stream.c
+++ b/sound/hda/core/ext/stream.c
@@ -143,7 +143,7 @@ void snd_hdac_ext_stream_decouple_locked(struct hdac_bus *bus,
 	u32 val;
 	int mask = AZX_PPCTL_PROCEN(hstream->index);
 
-	val = readw(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
+	val = readl(bus->ppcap + AZX_REG_PP_PPCTL) & mask;
 
 	if (decouple && !val)
 		snd_hdac_updatel(bus->ppcap, AZX_REG_PP_PPCTL, mask, mask);
-- 
2.55.0

