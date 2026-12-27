Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363245;
	b=UfK1CxqqNO2Yi6UmDROe+IgAGXPC0p9stFQ0y6om7d/BE2W6cjXAib7+6Lfg9rD9Tlru
	 HXTfl0G/nciEprxCVJy6Z8Peb0HcSMHwVQlYW5IprRsVDlkANCrMFT960i4PgObaK6d7X
	 Yfopa3RJlWbMqV0rSehNLxeYJl48M/gFwYBUAgV2fi5e0Zv6cB4VY6mnDbIhNA+Vg16Jt
	 ZEDlXDjRSXB4yL2BMR+kx/vnqiOzJFCxNKrymnR/dTGcTg1B3rAAp++Y5iRVJUE6Rw2Sb
	 GdaUAm/tY6OaUU7EQjpkt11ryVDI/i6+okwQFFZoOGYglbHEdUCWvUq8dG4HD05psWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363245;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=f2dxarkZjLT0+ql72ii8046TQt/qIaQ/n1Ln/eBDCAs=;
	b=qpekHE5aheXumZE4sOx/VCKsaLN6zcPuYhRCdsfcmvSQUtEKzezRRuBYtgN0Re21FMLr
	 7q9xG5ievlCvICt1wPfxgBHr3B09e4Y8e0NdRF5hVnm1qkdQTcCDZJzZarPVdgjXNTMRP
	 lsnHs3lo/Q0kruRZ0w5OgaCW9cqaDA1X7zm/RZkx949pTzDv08kLbS5TSTv6yvOLloA5C
	 OMyxN1X53++f5EuZ4h+w92Dja6/BJz5ISC+4NBSwNXK34NS3fEr6PKbDsMONOC1ErO9i6
	 Tj5sfnxkIPcns8YXObC8YkVwD1h8+uiai2xJzF1D9NESh0d2qdKwBIAeRGhZANz+ycA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="SIe/R7jD";
	arc=none smtp.remote-ip=91.218.175.118
Received: from out-118.mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74B6606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 09:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SIe/R7jD
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f2dxarkZjLT0+ql72ii8046TQt/qIaQ/n1Ln/eBDCAs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798363241; v=1; x=1798968041;
 b=SIe/R7jDN5aAsyj3UbH81I5mUlJ68OtChx4rsYnWy+SDYw0qhC/HVFOn3+ysAolMIXWJQhc3
 vnwi5Ylor6mo65TCJnT0rinfQUNt5cPEInT8kEstGODYSnCV0a444TyIDRPODhpks6tTRlFMing
 ravUMsRUHjIny9TVnV0kOVWo=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49a7282cd56b4e47;
	Sun, 27 Dec 2026 09:20:41 +0000
X-Mizu-Trace-ID: 49a7282cd56b4e47
X-Migadu-Flow: FLOW_OUT
Message-ID: <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
Date: Sun, 27 Dec 2026 10:14:32 +0100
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
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
 <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> The concern is a specific corner case: clock scaling with a fixed
> frame shape, where only the clock frequency changes (for example,
> frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
> stream's DMA starts before the bank switch commits, bus clash
> errors are reported, and the bitslot overlap between the new
> stream and the existing stream causes the existing stream's audio
> data to get corrupted. When the new stream is closed, the
> existing stream audio is restored cleanly.

Humm, does anyone actually care about this corner case? It's allowed by
the SoundWire spec, but it makes more sense to keep the frame *rate*
constant rather than to keep the frame *shape* constant. It's also a lot
more intuitive, i.e. when you increase the bus clock by 2x you make the
frame 2x larger by doubling the number of columns (except for the 12MHz
case).

