Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.73.205.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673871;
	b=bjWp99i3WAcyp7aDPQ8oGG4VgiZBy71CxQE1zNZasaSH15zUrsWXN4PxqX+iFRPSjGJF
	 yZz0wKEURD7eV/KExt0gAyOQSpoq/bkQ2M8WQbHhT7sPvNkRNIgWIZHoSFTX/Uz7b7P30
	 BJ81OM6zS1UFA9HKFqtya66F01ZiADDhdfEslSda6PixgHjmbwOV2K2W2krVjnxVDirRD
	 /QduA323xig4mKs1ypiuGhNlMAv0+8JYbQL7oBCA+6PmTVHmMc1KAXE2yA3fLsn6YUnnu
	 9WbRaX7mLC/3bUYqGzl6YtmHr7lnFbLDULBa3vFoqCbRQAa872F0KhtUKeWD2JQaWCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673871;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:X-MB-ID:Feedback-ID:
	 X-NS-SCAN:X-MAILBABY-ORIGIN:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:DKIM-Signature;
	bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
	b=epwXZePFOqR37KTKm/wEn9WjmNVlpbJ2kjyFs4MinhwL1khkvOlvEINL+pLVCXF601La
	 aBNfYZMsz7ChWwTKaLPTJ1ObI6PgJPWoAhjThZwp4vSjJUeBItmiBPyPdKUqbx/uSQn5B
	 7sVaKAvCLfSOWGOfXKYjxQejN3KxcZ692v1BF0hLOORZk1GfN6Ls4mk2IQ2WTZg+1Jwvx
	 AtgE5p0DJyJdePv/qBtRULNd87+bVHfg0/ojbF3DVlp0n4HOa3MD+Hxvfd1P95wbJ979Z
	 UKyycN80uIv0dyeO8JTONZNZXU2XGI3AxzWvABUnLLSiKmY1H57OH9IyyKPGhCQZthA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zoysoftware.com;
	spf=pass smtp.mailfrom=zoysoftware.com;
	dkim=pass header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=TrDU3DpC;
	dkim=pass header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=u0kkFgGX;
	arc=none smtp.remote-ip=208.73.205.250
Received: from relay3-o.mailbaby.net (relay3-o.mailbaby.net [208.73.205.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B9D606A683
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 23:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B9D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=TrDU3DpC;
	dkim=pass (2048-bit key) header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=u0kkFgGX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbaby.net;
 q=dns/txt; s=bambino; bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=TrDU3DpCsTsvs453wG/UJYJbf8LYqN+YiHxV2BAosDhWuuSCqn76EyPXhIS0nzGnBYOC13QRK
 YCd4WsBk8Bqh5UTwu6IhKi9zMqJDUniNZKdpFeeRREZJLcLvq3zHiB9/DIzdd4CgeJ/7CFgos5j
 X/yzhiRTUPNYKrHOyVRM0vU=
Received: from mail.zoysoftware.com [162.216.112.20] (Authenticated sender: mb84774)
 by relay3-o.mailbaby.net (MailBabyMTA) with ESMTPSA id 1a2c9510b59000cd86.001
 for <linux-sound@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 23:37:41 +0000
X-Zone-Loop: dbca6d1c1a25c5ad1837f4c9a815084b21cb40285146
X-MB-ID: mb84774|zoysoftware.com
Feedback-ID: mb84774:zoysoftware.com:587c46465b425f5d42505e5a4b59:mbaby
X-NS-SCAN: PASS
X-MAILBABY-ORIGIN: PASS
Received: from localhost (Unknown [127.0.0.1])
	by mail.zoysoftware.com (Haraka) with ESMTPSA id 7A2FE779-678F-4E12-91DF-03466F3893E0.1
	(envelope-from <ricardo.castro@zoysoftware.com>)
	tls TLS_AES_256_GCM_SHA384 (authenticated bits=0);
	Wed, 30 Dec 2026 23:37:40 +0000
Authentication-Results: mail.zoysoftware.com;
	auth=pass (plain)
From: Ricardo Castro <ricardo.castro@zoysoftware.com>
To: linux-sound@vger.kernel.org
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Date: Wed, 30 Dec 2026 19:37:38 -0400
Message-ID: <179867385832.533453.6118365839667214899@zoysoftware.com>
In-Reply-To: <179700556694.290339.5545098438552350735@zoysoftware.com>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
 <179700556694.290339.5545098438552350735@zoysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zoysoftware.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Message-ID: Date: Subject: Cc: To: From; q=dns/txt;
 s=s20260409331; t=1798673860;
 bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
 b=u0kkFgGXCIpyozQFWyyfWkIOBnb88uTXlFNhYbEJ9EvEOqUb95KnkvK4Iv9K5ghoYeoN60q51
 /zC8HnIOUcLrg/FyQTJEIVTwhfrdhRwEQo3GEzgTnEjPWKOZ/U4JX3IftAfHNYtgoxG7AFShbNK
 e9JOqYzYeEJMoSc5jYG95Q7Ns2YtHxBXMY8XtCWIjeUm0Z+nub6P7034s7URiDsJK0NRxNjo4rI
 mqe3D/hG3jfJngAZ9hk5v2gISH1dbmOkYa+ZcrH/PCxmfLxNdRWIh2qVv8gzUOrvwGYjGCdDPCO
 cb3vvwiCYoPFFxUNEG8vQP++wWERrIFR4zkuyFt2lSDA==

Hi,

Gentle ping on this, in case it fell through the cracks before the
holidays.

On Fri, Dec 11, 2026 at 04:12:46PM +0000, Ricardo Castro wrote:
> The main PDM difference I can see is the clock source: acp6x_init()
> writes 0x03 to ACP_CLKMUX_SEL, while acp63_init() stopped doing so in
> a4d432e9132c ("ASoC: amd: ps: update the acp clock source") and now only
> programs ZSC.
>
> Would restoring the ACLK selection for the PDM path (only when
> is_pdm_dev, or board-gated) be the right direction, or was the default
> clock source a deliberate requirement for ACP 6.3? I can test builds on
> this machine, but that requires temporarily disabling Secure Boot, so I
> would rather know which register sequence AMD recommends before doing
> it.

The evidence on the HP Victus 15-fb3xxx (board 8DD0) is unchanged:
with snd-pci-ps bound the DMIC PCM is created but captures invalid,
non-audio data; with snd-pci-acp6x forced it captures valid audio.

Is there any guidance from AMD on the right PS-side fix? I am happy to
build and test whatever sequence you suggest.

Regards,
Ricardo
