Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471075;
	b=AeNc2v5fnTXxs/Kr5VXfICfG/xR27yJausyFj++Vi6gl+rPMzNWRhGPDIC1L4Uc7J6Iz
	 N7WhfPcRHtVaJC2ntm/WQ4XR9VLAZhGavcAnlh5Z+lzh4PBgOEnGZdnjdytqFsiJTC/3d
	 Ag2cuW/1kKBRaxaNgwZd4b5Q+kTLvJCxaOL8CbXjgPUEf8K0/Kocd+FNPMoB2v7rzBILr
	 TbDm1VbnkWcKtJoF0tKy481Zf/JClCTe290xNI1w6KyI5lziISRGUIk2LdjmIKHYIjEFY
	 uBzFyCL6DkqvNA7eUwip9FBI0c44jx0wN5OE7Fz9ORQ9q9m3rKKW7dZLsC2gnHY9shw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
	b=K42uqjIhF9wZEErfx+/Uwpkv5ULTNv5VkHLvY8LM+vxHNr16gEm0jqnQewWLe7b53Hny
	 J8m9CP3yzN5wyZroGHy7hfGfqaxRL31ZDf1syKEXpjg1gpsLDW8JbOP6exQSA8u9lL/jD
	 8sH5sGEw3mWyd2+LKPNEzidcPglOnkzn2aZp+xwGJa+JFFJD0pPTeeLZBkstmKBSJl+eJ
	 SbapHOtlv006Wl08w8Vnu4ExaK6ZQZR7Xo1M+4vbWT8hXo+MYy9pfkZkVk+7SoB2jNpy3
	 /43o+5B51hAp+AaCVB60GOI7LajVn2Mn9yrrYkUTrIF5pByGp3Gfd4VsbGAYStvWF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6huQ5Wt;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094F0606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 11:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6huQ5Wt
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so3236150eec.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 03:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471074; x=1797075874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
        b=l6huQ5WtBrdn2ym6tu8tmvoReNSC6RPJjhFYVkhWu2RxCgxusQUeGsA05DkBk6edpK
         aHwclO1k5DixYMC5UahmCEGAabFx4vl15CmjAwnfW+fvXKHGCvVQ73+74Pvn6i4A3TNb
         bHLFUyHtp0NDlE/Og3ERaK/K+Q+I0Zl1JZSGqLKuZP9FglFntipBbcsQFBJqS7KHKNNX
         iQ4KGN5LiPWrPDWcp4C8MgobEkP1dUOVhiQE3nG/z2JnrGqmuOGcuwssv0UUpngSLlB1
         zKaRGCkl6uPMs7llB7dILT4DUvKutg+2L3tvvVbbGpNcNHIXUMTOUl1IsAYzh27EPbO7
         9nCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471074; x=1797075874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
        b=2G9k45K9ZHutu8GEdoeQpQxEMqh+qWguec10DRSv/Td0hMVY81fQS4j7GG4Tp5BtFc
         qD73l3XD2LEXZ5Q/eCSf4MrgFPjRN64Xi8UpVCZidZd5m2d8ZDOFmt9xJjPwLMwHjvAX
         qyo3QC6eF8QxF35gjzoUTv3EFdOx095B2QvBjF3qPEc+lb3mGjuSNevT7rKjCbtfPgV6
         tyG0Jz6LkIn0nqtl2N0caXgiBmZsfaiG65RJHNt5bWsCc9cRKGz/ivDmsaxMWKbvBDoR
         lzemEroYwVr2yqoQszHuNgLwyHj7KPA8o6T1UL0s9xjgdIW7TB/WpUSNgzelnjRMBsv3
         hTEA==
X-Gm-Message-State: AB4q+uF6iSrPClin51OSgOcQ0lQIpMRLrRKhmN9TdsRMJR/5HrsytL+8
	VX7p67fbh4UaiexcF8A924vBgaBmsuXZnOPpO+8LDjJHjbtqyechPlFQ
X-Gm-Gg: AZFdTZf1qXPtoArLnttcYgOq1iiJG3O2rOH7kqzcHqdUco1Yk1HSrvSOth2buD36p1w
	/m6hJnDn+zDIgTkZ+a9ERNDnQpDJ0YK2tJ7vxNn5sr1XrTKi/PUq8qAhr2KUypyzPIR9GcWa1YZ
	Sqk3PpGQl5WWK6DJdAobSgkDZoza843VjeKLCCW3MKHgZl8bayd863PMy4QTDAGyQDKvLkWEE/w
	nrRJxXl3oFpqMPfBOxf0ib+wAgWaMGC0oBu/0N/bd4tmPfkWzUgjhNzfOoOM45/UMKzY1RnEX1+
	ise3y3mQXWX1cyks/HQygiWQphj0e/ATvQEVsV5LrEcOB6d1jpVnWU7uZXalQj3YOlNQaBXcDAc
	d6/QAhiEpR3MxRUn+/O7hiVywsffbDcklwf9udPWIVsTcNi1oGuFOxXTxvJ3nddmPpRWmqhqCau
	Ufe/aL5nKCIk5FewxpxZm8/hHA/CvN1kE15snjlwpJax8wKWvc7W1NSrGS1iuMkMfxg+eVZai7E
	oIgLa+oqdEvI2yqQ8CcsXhKz5wnGPqtb3OBDR8VT1HaSpubB+DvPq5N3Lex35FglMbZb6uIoIF6
	iy3xaQRdA1K69+cQkIPWAKZDpEpW6rkW5fHq7P2BFLKMSl/7Rt5i8Ld/z7r6sM6EDnvMTJvT
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr5380630eec.4.1796471073857;
        Sat, 05 Dec 2026 03:44:33 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm18954321eec.23.2026.12.05.03.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:44:33 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Fix PCI connectivity check for parent buses
Date: Sat,  5 Dec 2026 11:43:49 +0000
Message-ID: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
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

The connectivity_check() function checks whether the i915 GPU and
HD-audio controller are connected through the same PCI bus.

When checking their parent buses, both parent pointers can be NULL
if the devices are on different PCI root buses.

The current code compares these pointers before checking for NULL.
Since two NULL pointers are equal, the function incorrectly reports
that the devices are connected.

Move the NULL check before the parent bus comparison to prevent
this false positive.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/i915.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/i915.c b/sound/hda/core/i915.c
index 6c068b135b7d..1eed61ce65df 100644
--- a/sound/hda/core/i915.c
+++ b/sound/hda/core/i915.c
@@ -85,12 +85,12 @@ static bool connectivity_check(struct pci_dev *i915, struct pci_dev *hdac)
 	bus_b = bus_b->parent;
 
 	/* connected via parent bus (may be NULL!) */
-	if (bus_a == bus_b)
-		return true;
-
 	if (!bus_a || !bus_b)
 		return false;
 
+	if (bus_a == bus_b)
+		return true;
+
 	/*
 	 * on i915 discrete GPUs with embedded HDA audio, the two
 	 * devices are connected via 2nd level PCI bridge
-- 
2.55.0

