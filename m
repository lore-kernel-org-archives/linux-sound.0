Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920425;
	b=BovStttEHbhsRbtXf1ZH57le2dTHPUeX/KIfmKbFGEMmaHfAYFmslT2YrOej7Nnlx8Rq
	 bFvkTOhoo7mY2y8suQrW7SNbvxWjvEaYFK2BQ9eR/wshmb9VrDDhY6sXw0Zaq1hBq6Ak+
	 Wd6FsRfUW6KgqpNwLtM40epFRXo+O3BPM/Wb1mhITxpXXw9QW+tSG0gzKtmpWY/tgn+wq
	 9nVd9giaPEkOUDxjnITy6em8hpvoD+Foha8PnXwOOGoW0/7l54P23sm9BrWim46yMZf25
	 uajQE3j7jDHQJLFcEHic19rR5oAoUd/HBjbRVOS07R5b6S52yBHGYIYXd2oNT1yvMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920425;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iSEXAUgailqD5Lcv6BQik98W8CfNxq5OQvC1IqNVvM=;
	b=i96114JHW9Y5mGClywJPZW4dZ8zxvvUwols3HKXG69CGD3MLjNaFykvf9U57dEsQQi2O
	 odYnwF+cdgvX4+/gL6GVM/jQ1DT3vfmmdU7FgJY3BXQF6BgDhaPeMQiSYEQhdbYHlADRi
	 YlwV1lz81NhQfeY1QPddVVZgMZwpxNfpGFj1JnPgPz8+OHd+kvsIg8zAVmtSPR46Gmb5v
	 yANWNRXq3Wq/Y//5+DMlZX7KodUgXcNQd3naeUE+xvqPnRMXOs4+2jYCkQ44T4P6stvdy
	 PL+Tx+tM+OzyLg/jvDZ4LhmF3plh1qvyFlhUtbahkUlI5N7nlGdpsDuk3cvCIBOcfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EE0606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 06:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c2013a1efdcf11f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:14cce117-6e63-40a8-a4c8-fc825c7ef6e5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:450848277492d580a96016220c91901e,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c2013a1efdcf11f19a56ed5b684f684d-20261222
X-User: zhangheng@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhangheng@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1950765725; Tue, 22 Dec 2026 14:20:18 +0800
From: Zhang Heng <zhangheng@kylinos.cn>
To: Ai Chao <aichao@kylinos.cn>
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	linux-sound@vger.kernel.org,
	tiwai@suse.de
Subject: Re: [PATCH v2] ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42
Date: Tue, 22 Dec 2026 14:18:59 +0800
Message-Id: <20261222061859.180264-1-zhangheng@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221101340.2609465-1-aichao@kylinos.cn>
References: <20261221101340.2609465-1-aichao@kylinos.cn>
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

Reviewed-by: Zhang Heng <zhangheng@kylinos.cn>
