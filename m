Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018189;
	b=Q9hQfEcFRgUelPIfQDEEnwMv3EAyvlIbTKFq3TgOLVaBwB7oj31p6kHOP8/z/jW7twME
	 AAdqwicfp41Fb6Xx5B0PHvOraPLwyWmIddPZxXspudyr/dh8uZO8VacW0prZoRrzT+S5r
	 bTYT6NjBjONKgXiq1M1CcA62WqpEDkDj573MMc3zm6ms+vh3usqP/sbfLAGGu792XNd3q
	 RL+LIy8yPGQuCWyQSXWLD3O1W7f4dZNnrk8SucR1ZocVs8lbgTBElWz/kDJxabN7gZm2R
	 Ecrnu63p32u7xzmhGMz2qHoUxw0LDCnbSd7V2RHc2boDT3agbBk1i5DBLXyCYAD7QjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bwg7o1aE+KSAFvqE2ELDTtd7RrdRcCjVdVoPNvKmYuw=;
	b=JKEVgPWlQsUyXAKxNCIrlLeatsk7DFQ3DmTBVx+VNeVXfaRDdpHj+M3LBFZWNgS3V82j
	 sdjWjmYRxdLbguwnaMzzzpb3BUdv+KDIag40fcoiDr5F9zShXfyXSwKGQ4RM3H4sFkudf
	 vRC0BYey+Jl3xjIK16DW7vzujOFucBB6lcU6TUemTVF7wuhOyc0j/da4KIdkiCrPatqsQ
	 ZZmbUf7FX6RskFAMEJaw9eMTideUstNmHJtOHVyaSyTnWhYvDj6nRSs0LScYLOUqBxOIY
	 BYzmS1IvZ7aNX9OSavlI3SsHSohdjuha9ZafOxNBhS4BNPHJ4CNuIN4rhHICd3Su+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wTQZD2/s";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44FA606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 09:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTQZD2/s
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d01d7e090so1013011eec.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018188; x=1798622988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwg7o1aE+KSAFvqE2ELDTtd7RrdRcCjVdVoPNvKmYuw=;
        b=wTQZD2/sfmGDmuw5NV+sn2xupJPa5IyzcFVJ8X0QsNZvQoqcb9SfUzKkRbyMilg2vG
         8QaX6/mfvU3i521+6MT+mvLUqJ/MVqkUGocjYZIN/DjRobiiZAjxG+ZxdZ8VaGgNHNBj
         BwFN7AmlODKtazHok4/z/0G/8p3Cg1RE+GNXZuqbmDVONpCHU2IL+SzMlVTjwzWV85p4
         NVbkUlyNacWhUt3VF67daw8mmyl9Oagl9F/WVk10szKDK4s5oYXqFJOd7H+G/npBCQfG
         pirCA/zyd8rXklZaIhOan+FfARgji2zX1aZCMtSO7M1l4QyJLpRqIX/lAviHZkIE2IZm
         SgFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018188; x=1798622988;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bwg7o1aE+KSAFvqE2ELDTtd7RrdRcCjVdVoPNvKmYuw=;
        b=CslsFTjlvnkBNsYl16Z+QzwMcRGnp8EChhTwfyrol1Zxy6tSURuj3PWN2BOkSOrSXS
         pjJOM0cFbrnHPkQJ9Me9ZAj9/O9bzYAyQxWm+j3Su0LApJvu7X7aZ2kAQRvERQiDT6r3
         Ik6tvv/fQu5j7zq2kHkgGOJSX8Jvowk2vOfem0ud8lL+JCxJ4YPuxaG2YAmuvI3bGMb+
         oea94cKaOOihOxIA2oluTGT8ck5qkmqwTKvD+lVJVPInIoYW/2YB9XKdHFam+9u+CrKj
         MAEIv+nbMhkhIO9K4jHToYAO8ikVds15/YfdFb9uqR+GTs+AgCvtT9w4nK61VBR/uKUS
         Gaqg==
X-Gm-Message-State: AB4q+uGB2RgSVG52Wym+whAAzpEWhfo59DGHBnBPV0wCS8dQX3+qulid
	0IN9lFt4B4mmMk7RB/FJuRjeGHNFedoJRip0HjasvOH0rkgzyC9SxKGW
X-Gm-Gg: AZFdTZfTFNx0wDcxPYJsty87PYLWXDSLppfF1LPkzGzD7PcAx7R5e68kuE/4tXPZHtu
	4EBBm4QzO4tTwofdDWH3IacSBmkRYJDiYrCjkkeNe2grK73FpeHVsWYCua2KoQUuruf5PLoS2pD
	iHiR1AKjbMjAcRJlvbt8gnEQ1MeSykdhh7BixdzB1nd77iKGkd/ugwwkXUya45diJ/OtKLR8cME
	XZLF684w49MK591Xvs8Ax2BT7YrVGgeyV97fQqQfbRzvYewvrrc8LDwDcGKLPF936VE+AGCZBJf
	dwuxbift8TmSqfnGHZwFebKKXtnJavJguZ1bS8n+nxoIcIMhbgtNj3vQHDMzFgu6WKcS23dUX4X
	owfDGAJ6ApEHTa02QUN79Vrb9cKuLW6TNudjk2/L9+OBBkKsDAHuQve8NFi8fp2kNFKOBWV4XN7
	pBRWdlbIgiTMsq0H6HyOU9y9icQHgVgLNP/FQaWnTGEQIpls7Ydlu9/eWGJNS2JQ0D7D6jvMk7U
	eVW9KVEjecIXyWkJTxgDPvzLIHGYvE+YcGFB9/v61bqM6891pMUuJEKrCiUH2Sd0BqXQ+UQAJXh
	w7UxrvmX9jEjFFiNNGpL3Mo7Pa8mXirQvV/NgCKsG1US6U4eRVwQgnNBPEibmz+6PRp1ReByII1
	PFftl9BGQrhtiVdsbzMooch/dnGUKZWeu+ufQE9w=
X-Received: by 2002:a05:693c:88d1:10b0:38a:33af:4895 with SMTP id 5a478bee46e88-38ad4b0099dmr5892941eec.13.1798018187174;
        Wed, 23 Dec 2026 01:29:47 -0800 (PST)
Received: from pop-os.. ([41.122.192.206])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm9589953eec.0.2026.12.23.01.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:29:46 -0800 (PST)
From: =?UTF-8?q?G=C3=BCnther=20Muller?= <gunther.muller2008@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org,
	=?UTF-8?q?G=C3=BCnther=20Muller?= <gunther.muller2008@gmail.com>
Subject: [PATCH] slimbus: messaging: validate response length before copying
Date: Wed, 23 Dec 2026 11:29:38 +0200
Message-ID: <20261223092938.134632-1-gunther.muller2008@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slim_msg_response() copies reply data into msg->rbuf using the
controller-provided length without verifying that it fits within
msg->num_bytes. A malformed or unexpected response longer than the
caller's buffer causes an out-of-bounds write, for example past the
one-byte stack buffer passed by slim_readb().

Reject a response whose length exceeds msg->num_bytes before removing
the transaction ID. The transaction is then left to time out instead of
being completed with an oversized copy.

A temporary fake-controller reproducer on x86_64 with KASAN triggered a
stack-out-of-bounds write in slim_msg_response() from slim_readb().
With the length check, the response was rejected, the transaction
returned -ETIMEDOUT, and KASAN reported no error. The reproducer was not
included in the final patch.

OpenCode with Deepseek V4.1 Flash Max 1214 was used to assist with the
reproduction of this patch.

Fixes: afbdcc7c384b ("slimbus: Add messaging APIs to slimbus framework")
Signed-off-by: Günther Muller <gunther.muller2008@gmail.com>
---
 drivers/slimbus/messaging.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
index 28a02962305..cc9eef7a4db 100644
--- a/drivers/slimbus/messaging.c
+++ b/drivers/slimbus/messaging.c
@@ -42,6 +42,14 @@ void slim_msg_response(struct slim_controller *ctrl, u8 *reply, u8 tid, u8 len)
 		return;
 	}
 
+	if (len > msg->num_bytes) {
+		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
+		dev_err(ctrl->dev,
+			"Got response with invalid length:%d for TID:%d\n",
+			len, tid);
+		return;
+	}
+
 	idr_remove(&ctrl->tid_idr, txn->tid);
 	memcpy(msg->rbuf, reply, len);
 	if (txn->comp)
-- 
2.43.0

