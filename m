Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292102;
	b=cTNZuaqAyNpNiir312POHDe16Scb5P48k7EhONQisCweUNKTK2Dm4M2Yz3l1x/+FiYwB
	 giwPurpVhWFPt/zhwMBKfV4ve5JMZfHiL1WHtU//8aJ/CZih6dTMgEb8fyLio7AWZLinW
	 PUtrLQP9zGNAdLgU+ZZN/WLcQJWPtz4jTQWLIvTYOFmxGniHJc00WdA/dV/lcKUcj2vEy
	 ipjEQ+2/09HtUZHolhOkOvvDhPPS1LYCFNYHsDASTuhY2GimAI/sYndIqkI1ioI/KMmQx
	 rR+Hkl1HnWtkg2jDV/wz8v0mLs/XSgfgVlSJxtWfcCn0oIiNiVEWwhSHj+koUACviDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292102;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WmAUOhodh/p0jnPqjusvEv3SGPEQfW83fBPu1stk0SI=;
	b=sFo2GQV4LEk27OtZrWDZasF/lqdBoD1CY7qhUI6y+kU6nnactO66NbRCQZbCVtvgZ3LM
	 C4WHfA8S2PMLCL8ab7BBd0ZRT+h4EvKWfVqZFHTHmmE+che4wbi5f4XJ1C5uwpBIuBDEm
	 BoCpJ1Og+S4uTD8Ov9oSE8sbdFwAfbP0AKblvEJ4m//so8C6LGeNw7WNyWrpt7Ps0VuFa
	 ee4xLU0nZWPoUfztqTO483azFpaa3qZGMG0NHkYsBk9f42rWKKeCxfuLzJVuIQ1kdXEKj
	 ti8IsoIShQQwCjWZ5oE1WJemrzTzNBdFHNr8obcNitFsESmSw7MCMVwq4sGOHQc4yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xSUtfXID;
	arc=none smtp.remote-ip=95.215.58.152
Received: from out-152.mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E382D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E382D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xSUtfXID
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fi3Qn+xGPYj0QmjEoa4ysGzcQoDBCpY4tboRSCKN9zo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798292098; v=1; x=1798896898;
 b=xSUtfXIDiaprQ8cKcQBCZXlDLj2HaO5FLYe006sGkfLB9FDQGaLEO5Tu2ZWQmut7wa8tcd2c
 GWMvK1T9YfeOm03+chpiwxPSKShSyLe0jQeI33zxOvDVeEsmd9R3ggN1Al5hoXLxKzBnOc9daOQ
 l91slf25h1Zn+xmVUAiCDUOY=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 884c478acc2b2369;
	Sat, 26 Dec 2026 13:34:58 +0000
X-Mizu-Trace-ID: 884c478acc2b2369
X-Migadu-Flow: FLOW_OUT
Message-ID: <6a5bf10e-3159-48fe-b5a4-05c715c8a602@linux.dev>
Date: Sat, 26 Dec 2026 14:33:06 +0100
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
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Subject: Re: [PATCH 0/2] ASoC: Intel: atom: Fix low latency streams
To: Jasper Firth <jasper.m.f@hotmail.com>,
 Cezary Rojewski <cezary.rojewski@intel.com>,
 Liam Girdwood <liam.r.girdwood@linux.intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, Mark Brown
 <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
References: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
Content-Language: en-US
In-Reply-To: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 14:11, Jasper Firth wrote:
> On a Chuwi Hi8 (Cherry Trail, rt5651) a client that asks for low latency
> makes PipeWire underrun continuously, because the driver does not say that
> its position only moves once per period. 

That's not quite true, just take a look at sst_soc_pointer(). The
position is updated every ms and available through a mailbox. The
position update does not depend on the period completion or DMA updates.
Using the INFO_BATCH flag wouldn't be aligned with how the position is
reported.
