Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104737;
	b=UCk6hTaEwX2q/yWA4EtQcMQJ07259JisOKxnODbgcfjxohnh5fLNY5TZkAWR9j1gaofZ
	 frIljhy6m/E4ezVGbdkLKUrtgV0V73/IPF6lGHsB9CI8FQNk7awR8YI/0y3FqqriEf3e7
	 74FVVM7biZ0ANvITyJQQziXFNqWZncEu7vQH01TU24HJxtqbhaKpiZVIDvLRrk5gkZVE8
	 xd1Asxe3Uo2N2pdbNKI0hyajcOhK61dx/QOxBuKh6ZsWximyQFeR1MYlzpbfxJFxwBgq5
	 Qji4CF8nBVupXd2pCHDYzGTbntktMItdpMqP5/Tst2vSGk56WyWtX5XcS6vRvkTZMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=E1IC6yvPNJzjgCxPkNLv9+jBd20276Gz2rDk5hsaw7w=;
	b=3j32kbbKrTEagxzIKO8DES2QLI0WsceRGJayKxThAOvClfvvQ5lsLzu5IxxWg3V9qZlF
	 roa7FiWtuohjNkNFwUFGi1zv3G9H6efOquMc6P7JSLa9WUSJwCid7xQVrDdliFvpyjkps
	 zR+NPP5zztRTyAGrjS349YJF73HPqskMIMkp3sifGziEFOxrV1RtIN7Pl03Zc7r/+eWs4
	 Jbff3xCVHmO5bY0BtZ2uiXfkfl6BwCJfvN6TonfmJpmE1V+6c/nYugPB4BwaQR0CRWbGp
	 NY50DlDnQqYCM6U2o2bR4EYuqaBMhcEABT5vPsFpZQoBzxoKBc5nxOXgtROakPeVmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj3IdBIn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE153606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 09:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE153606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj3IdBIn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so252341f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 01:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104735; x=1798709535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E1IC6yvPNJzjgCxPkNLv9+jBd20276Gz2rDk5hsaw7w=;
        b=mj3IdBInaOUnRyf48lksiVRbOLMdoEvQcFTMi7fPi4Xp4+zgLSJwDoSNwX+IjRip3U
         FWucWoylFqZhiI4CCNfR1TiDDqsWIzqcbwDMZA3pJaaB1qTWTLJaP76Z7iSLrEJc+2Mv
         rX643uUdHb9OfijPLvWU+ClE6x0bcbLY5JZhVwINBqa83sRDGbALHa74hjPZ55gor7Iq
         8rmFLLAF7Bwtp7n7H6ohbOKSTCH/wmXgL8RTDc80ZNpTuPBah04G5KxdTZy1suV9n5eZ
         ykuIOB+mMDbQdNaUdlMVqbve0TjD+IjGu7BqT/AM/MkIIjwwD6kP9YuNZ0NIPXGc9PpF
         75hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104735; x=1798709535;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1IC6yvPNJzjgCxPkNLv9+jBd20276Gz2rDk5hsaw7w=;
        b=bW41JrTn5PgmzCwPoRx0SMwuFYZ7uN7HXXBSLzhnY9avXRYC0JElLAH7cpnSXbUvAn
         40YafZkP6G1KrjG5mcIRyMvaEkNur6vAE95gco0UtssgmZQUwYEi3ZflHrn7KldH1EpU
         quIIFMcu3a4TqCQV0YYFZJ7IW7ePL37xWG/+zgsqmLB/pYx/GEf2fZ+PnvcDQ7cGQWhm
         XZ0wvrOwI2qnbXZlM6k1WPiD86rRcDzVaFE/xeruVXKWIsLrA7kwU6gQVsqkq+OIfjJC
         eibQcH3CiJOmZCWyaSXuVaQodHMOcpwEVODO72VPlvnkHGyYP0Mh7W48HlGGsCpCxqjN
         FYVQ==
X-Gm-Message-State: AB4q+uFrC/HGU7Fbzl2stOVTxM7z1V10ZNXJf62m8wMNtDOenljkFOEa
	QxGYSpRYPJtINcYifbKU1dckq9YfIn3ODuWXoQy4tgky6hZaCpWOatog0g+oJwN59V4=
X-Gm-Gg: AZFdTZdtn0lCI68xB1CItqb4mVWaDvMi37lERbWgnmbZ5Sf0s7CniJh4ty6so+Byige
	TlY1KdV5cez6d2KxQstZrV09pTWlnURNHNm9vWp49tQK10HCpkRTGYI0IWUDoKcl0gYDAfEp5S3
	fDxvcytxqNvGuRaMAHpq/tk4h3Fd+5iGvHrfgcgT60IAAv84JceFjZim6HXCuQslKH1NOEibW+S
	ONqSMSTQwE08KCxxrjYzczHKtv9j3V71C8IkEP6xhj25MIdfAhBTgFLwApQ/KJ5vF7MaAVxbZiH
	wwRgQeHKX4zpWj+puya8xQ5ToKyb7r90pllXJlglxpOt1tAV779z/5uNj0LY+JFGC9QTCEyUsBc
	yAnDsMT8AnXKY159iIWZVUIRTP6Iw6nXUr1AebNBGlH8fHCOG2RTQoGbVF7WV0mplM59GNDJ7BI
	t96Bc/aOXa1408thpQF5D4x68PeRUVEpjfir55NkoC7XR9lDXHEBKhQ7L7XT+VSeQWBi79hnWsa
	2aEx/MCeuHm/1qKLPGOWaE3ZUzSeJuRNBaSd81kAXjDSk4w7mH0oNijTonO4R8NmC1vW0PFv8Yx
	6oZWA/VsmiC8W9DecbD1Nc+UyNtm/ua68WjuIusepzyUQDAvrRV4TZKeQY8x02aebnVNpqJrZEx
	kIyLxRjNx8FeJISUhXKayDfIyqXOdUBPDxGf0kfBnTiWDvpdYRi/+KTkTJyhL
X-Received: by 2002:a05:6000:2002:b0:4f1:51f8:c476 with SMTP id ffacd0b85a97d-4f151f8c69dmr1534192f8f.29.1798104735155;
        Thu, 24 Dec 2026 01:32:15 -0800 (PST)
Received: from ?IPV6:2001:b07:5d31:536b:cb0f:6309:883f:78d5? ([2001:b07:5d31:536b:cb0f:6309:883f:78d5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm11155481f8f.43.2026.12.24.01.32.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:32:14 -0800 (PST)
Message-ID: <a09c1a2c-cf0f-4b5d-8f94-f4982d8ffc0d@gmail.com>
Date: Thu, 24 Dec 2026 10:32:14 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Agostino Tasca <agostino.tasca@gmail.com>
Subject: ALSA: hda/realtek: mic mute LED not working on HP ENVY 17-cg1xxx
 (103c:8823)
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.de
Content-Language: en-US, it
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

the mic mute LED does not work on my HP laptop. The mic mute key itself 
works.

Model: HP ENVY Laptop 17-cg1xxx
Codec: Realtek ALC245
Subsystem ID: 103c:8823
Kernel: 7.0.0-48-generic

By default GPIO data, mask and direction on NID 0x01 are all 0x00.

Using hda-verb I set GPIO mask and direction to 0x04, then changed GPIO 
data:
- data 0x00: mic mute LED on
- data 0x04: mic mute LED off

So the LED appears to be driven by GPIO2 with inverted polarity. Could a 
quirk be added for this model?
Thank you,

Agostino Tasca
