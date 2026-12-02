Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195103;
	b=LB2I11/lQ11d/2t2B2jSRKjf1HmoezEW2jYMxJewpJsBxi5XDJIYM27riA1Eeyhs8LFU
	 VTRXodnVMUAp4xW2KZdoM/2GyzQ3z9YLqiDKMMQxOK1R12XuWKPIPebIyvbkCBuNCfkgR
	 zmqfPz3cUePhbz2Vppd1UAgzYniIvfIf/NptnMR/bGIldNeYP1uZ3BPMJuMq7VsNhsT7j
	 K7BA8sdEUJ5xCyncaHcgkQBQyEk2MXH9cSHToLfsjrrUpeJFhF/JdLKiz7lnXs7GH7tv2
	 k+6/wxc3gpNJXSGaeNdjW+E30+Pef7tdy0K3WzIGFsxlsxqYiUTysaqupOMrHwJr3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
	b=cWCxK00eA6VV8SCO7iEl5JjEz9/xpqIALV/+d/AFFOAKJREwZzdi2mGG2EHfdDABUSsh
	 VpGGQ/J3aa6LdpNSgaBR225RxuhPP8jc+4uAwCRi+XJTGqfTiyFtXUSszf08ujnYEGfl9
	 gR2hTQpwOgMmUnQys3MhdpefIWjsB1PohYcIlk/Piv9LUDhNjoJIVt64uNavy63Wmq1t3
	 hKTP7tvhSn0NuQC9K8q5LegXZmByvoICJH1GD+wJ7kgVmkF+mAVNnuKFmSvaRH3EE15ot
	 KRkZEPAuHcSh5sRr/WoLaijPbJo5uV2UN+z4gkB2NylyJXt78U18RGmwRrafo+GrvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjZfRGy+;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B022606A323
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B022606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjZfRGy+
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-18818daa3e7so6337448c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195103; x=1796799903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
        b=sjZfRGy+zD0kuEJ5nWtC6B7MtgUPvo6B5dc7j52R2r3UVNrRo4OScCFA976sID7xKa
         sRfg97RbC7k5eldNafdjytG0c2GY4C9CkjhsT0KC/GzVEWOvvziM4nazmtmf4BpxKC7C
         pQmKVXVeExzZLAVwIBqXKbH4qhCyTP3HbsGcRtT2IdVkT03fOn0flUoD9mOXNOuFyMVo
         0MQKEVE4nTQMCa9pPqqiRlkBXV35jWWbPLGsgwX/ZXSUbI6gc2YSDSH4YfKzQT1mo2Wj
         DE2zqFwUniy9HErfh/EKLil8nKPBfJfZ8XJmKPuzdzyXB8AEitMu577S9AON58Z0NYae
         Ceyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195103; x=1796799903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
        b=VagQAsDz5+fY0atFjuYUuByxkxikGML885MVaT9dRMQiZz7ESOGUM03R3Gv7GhRsIO
         Qxu8tOe5TPb8yo8mqYc053jC5BqW5NX+0MpGqnnMkBvzrO0N7Yo+3KOdBy9JS9MoVz+A
         7DE6vBCesD3miOQjiDeYfDwCAjMigw7RvLWKt1XN4Nw5bdERl+InCxYNeFctcETieF92
         6nNIWANCEQnR7sGnh9OQCd4BMSPiJxLZ5G3y68iP1gWFs1OD1Xsz603K1WISQ3x0Mn76
         sF+nCbpaH9TV5DEkCXQlz0rTIOEwLJBlMmKEdhHXeq2+2+NtJ2tFHNh9go8/HBEtjCG4
         EvYg==
X-Forwarded-Encrypted: i=1; AL+hErH57tjT+kZ+0k34h06zJV1ZOFmM9xw2gQlzf+orQCSPi9cuzZ2Ifw70UlTjrlmuPFO3yl1ug9uDXvMEWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z92DSWnIoGYJsiYYRF0xpUqUF6XBsub1AyjYLzpVMXLY45ZkRS/
	SNH+QYdSpoaEsPhqH2vOSt/XgRsAkqFLYPMs5xc1riCmvfqfMZzG2AcO
X-Gm-Gg: AZFdTZdS80OuUcqjt/lJ7EvnvfzgLtl7tB+8TtsqoHqKZ4GJakARSUsfX98AgjYndbk
	QLDgFwoypP+kt8HGB3JEgfypbqrCIEEPd/0o0HMtZIHJcfm59808p2gbvFUYEQyjD7pWLh++CWP
	aYRzlyYe4EsTa3o9+QUp6l4kl7yabRAL7kSVm5Qs/FlpZAFmvBqtM2VtcDlJvs+0NUiXeEpb01b
	GhfQm81WjInh2KqwVS7izCS11Jg1jcYP1siqscH+FoO1vYDD1jjA1ofmkUYL24Hu5bD+cQ0CX42
	diYELYlIATtrngbKKPfkQxw5JDWeHYTDrbEwOQI2i17abx07Klc7gP8+VkiZLpy38qsV0ZlG3FS
	hwr4/ZOx1gdDP+iCJ5zohd6S6jbOy9LiFjsbl0F6FeMT/fug4DcbV6axD7taMyb/VI+mCPu52vz
	errUUqEEgby5LJlBYgriRFfdZA2q0s9mYWji4mrTRlwoIyHKMcOFtsXoxTKNteuacJdliQ+rKRA
	EfJ5lwGAWSoUrEMIbfrwgb+qFVmPG1rCtOxXgSHQ5LBobdRpWieKtOKYruqTmkToUfwHNmAotTy
	DP4CV/JvZw7TmpmEkuY5EGr+lHkiboWIJ4u3E0roUELMrkCnCRgzXg==
X-Received: by 2002:a05:7022:e80a:b0:1b3:a8ee:a0e5 with SMTP id a92af1059eb24-1b5567e6419mr39867043c88.2.1796195102385;
        Tue, 01 Dec 2026 23:05:02 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:01 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] ALSA: bebob: bound the stream format entries to the response length
Date: Wed,  2 Dec 2026 15:04:50 +0800
Message-Id: <20261202070452.732525-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

parse_stream_formation() takes the number of two-byte entries of a
stream format from buf[4]. It ignores its len argument. A count of 62
or more can read past the 128-byte buffer. A smaller count can still
read bytes that are not part of the response.

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: No change.
v2: No change.

 sound/firewire/bebob/bebob_stream.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..8eceafc70a44 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -730,6 +730,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 
-- 
2.34.1

