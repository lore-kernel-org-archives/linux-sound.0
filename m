Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618787;
	b=POPjHOxsNqUOmLgfUHpHs5NFjzVuZRe7of+gPsLxzQ8ES6nckFYaZEEQwPvpMdugphAs
	 FPLtz4auzf1ATAIO1YqTef8TddhCdp12+8igfutgT8dPKd7qT7YlMVQ4SyACTgyB455lp
	 LvGhzyQImCl0/PkOReRuYZeFSqQvPVi/CcZXN+JG1C53klx4o551vRRPGrUZXD6JoMZe3
	 vBUsoLncwi9zA5q07cTN3Nz3M6tKm/Q8o9e7Wo+2o0OaXPT1G6cm1XLeiCGtmuOu6Ba97
	 15Qca5nk+g7LC7A8VZjdSN06HQAxa54Gd680RxUQASXubHNZan0vkb+aXuT+B2AmvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618787;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gJcIphPMDHotM7lqaoxVwW4zTPUYUd191kK2lPVu5V8=;
	b=tL58iZxYj//pHxdvIRem6+6eCOz1l/kQlWyNu4n/6FT1JFl4Hkp/32DPvF7UdnfKyr1k
	 Z6Kaa8c8W2ekz44deNWCP9mkS3Cc1bGRNyXBSqN5TXoTe/heaQoRhISJaqeS59uIm/QuI
	 V7xF2sKZ7FlTsPwA+yuLK6eyQqv55C4x6mASiRh1RFfabw77nulieeYo8O0YX627eYZvQ
	 93wtcgH6Ss9z40C4CduM+6AgJm2cqLZEHtCEo4jark3HOaDdC5PjXgiIuWLEa9TPvQ4c6
	 RIGdmocjyFw+4VWv5mlvFM9kVsV2a07ihNmUIClbyEiMBsDAM6fhvNirC3aU+dAKBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxfdO3Lt;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AD7606A32F
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 18:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxfdO3Lt
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SmDgeKWFC+DwkTDPi8hweD+wMK2vWgDzeBNyNyglNfk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797618784; v=1; x=1798223584;
 b=IxfdO3LtTQcL0vPnPe5PH9sWGpsc/YnRO9LoExF5RmFsW3lPpklqVyPN9/EM7QS34ly4TZJ/
 Lso0Ds9P3weXjSPBonL//10gA1Q5uZEZxvMUxrGcjPVKhgS5aRN5XSFeEAnJbl5lTQoSXc9diGd
 MZL5cHGN+C/XThSH+fh5j190=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 72ffff926dcc2be0;
	Fri, 18 Dec 2026 18:33:04 +0000
X-Mizu-Trace-ID: 72ffff926dcc2be0
X-Migadu-Flow: FLOW_OUT
Message-ID: <5cdc08aa-fd1f-428a-b0b9-161209969c7f@linux.dev>
Date: Fri, 18 Dec 2026 13:08:56 +0100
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
Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
To: "Liao, Bard" <bard.liao@intel.com>,
 "Mukunda,Vijendar" <vijendar.mukunda@amd.com>,
 "vkoul@kernel.org" <vkoul@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>
Cc: "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Harsora, Deep" <deep.harsora@dell.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <SJ2PR11MB842455D98D50E59DC7693E64FF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <SJ2PR11MB842455D98D50E59DC7693E64FF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/18/26 12:00, Liao, Bard wrote:
> 
> 
>> -----Original Message-----
>> From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>> Sent: Friday, December 18, 2026 5:25 PM
>> To: Mukunda,Vijendar <vijendar.mukunda@amd.com>; Liao, Bard
>> <bard.liao@intel.com>; vkoul@kernel.org; yung-chuan.liao@linux.intel.com
>> Cc: Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>> kernel@vger.kernel.org
>> Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
>> hwidth for skipped block offset
>>
>>> Exactly. The failure is observed on AMD ACP7B/7E/7F with fixed
>>> 64-row frame shapes across the 49.152 MHz clock family. For each
>>> supported bus clock frequency the dr_freq and frame shape are:
>>>
>>>   12.288 MHz bus -> dr_freq 24.576 MHz, frame 64x8
>>>    6.144 MHz bus -> dr_freq 12.288 MHz, frame 64x4
>>>    3.072 MHz bus -> dr_freq  6.144 MHz, frame 64x2
>>>
>>> For a 2ch 16-bit stream at 96 kHz (payload_bw = 32 bits/sample),
>>> all three configurations hit the same boundary:
>>>
>>>   12.288 MHz bus (dr=24.576 MHz), 64x8:
>>>     full_bw = 24,576,000 / 96,000 = 256; bits/col = 256/8 = 32
>>>     old: hwidth = ceil(8x32/256) = ceil(1.0) = 1
>>>          1 col spans slots 0..31; payload at BO=1..32 overshoots
>>>          by one slot -> audio corruption
>>>     fix: hwidth = ceil(8x33/256) = ceil(1.03) = 2  OK
>>>
>>>   6.144 MHz bus (dr=12.288 MHz), 64x4:
>>>     full_bw = 12,288,000 / 96,000 = 128; bits/col = 128/4 = 32
>>>     old: hwidth = ceil(4x32/128) = ceil(1.0) = 1  -> same failure
>>>     fix: hwidth = ceil(4x33/128) = ceil(1.03) = 2  OK
>>>
>>>   3.072 MHz bus (dr=6.144 MHz), 64x2:
>>>     full_bw = 6,144,000 / 96,000 = 64; bits/col = 64/2 = 32
>>>     old: hwidth = ceil(2x32/64) = ceil(1.0) = 1  -> same failure
>>>     fix: hwidth = ceil(2x33/64) = ceil(1.03) = 2  OK
>>>
>>> In all three cases bits_per_col = payload_bw = 32 exactly, so the
>>> old formula lands on an exact integer boundary: 1 column provides
>>> slots 0..31, but the payload at BO=1..32 requires slot 32, which
>>> falls outside the window.
>> Humm, I don't quite get why the offset would be set to 1 by default. In
>> all my simulations I only used a non-zero offset to deal with specific
>> channel mappings or corner cases with streams having different
>> bandwidths. An offset of one was only used for PDM, never for PCM.
>>
>> For 50 rows 24 bit data the assumption was that we'd use one column and
>> have two unused row48 and row49. If we use an offset of 1, then we'd
>> have an empty row0 and an empty row49, that doesn't sound right. Bard,
>> can you check what the hstart/hstop/offset are for typical uses?
> 
> I checked it on an Intel device with single stream and  got below data.
> 4.8 MHz, 50x4 frame:
>   payload_bw 48, hwidth 1, hstart 3, hstop 3, offset1 1, offset2 0
> 
> 9.6 MHz, 50x8 frame:
>   payload_bw 48, hwidth 1, hstart 7, hstop 7, offset1 1, offset2 0
> 
> So yes, the generic allocation starts at block offset 1 also for PCM,
> and with 24-bit 2ch we have an empty row 0 and an empty row 49 as you
> described.

Well I don't see any reason why this offset was selected. it 'works' for
50 rows but not as planned. D'oh.

I vaguely remember the selection of the last available column is
intentional, but the offset value makes zero sense.

Can you try changing the initialization port_bo = 1; to port_bo = 0; in
_sdw_compute_port_params?

IIRC there was a python script this implementation was derived from, I'm
not sure if the problem was in the initial script or a python-to-C port
problem.

