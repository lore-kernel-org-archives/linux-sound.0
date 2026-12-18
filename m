Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585956;
	b=L0+wISlx7PfK87RGBtygNsbiSWvCXLTVsQ3tibywBMznXjBZ1DsVCSVcOmTXdnOfF8nG
	 a+3amc1o3KYI7Qxs+aluf5lHdJC7lr4W8A+8JCkM5gnRMOdbIX1TWlYjEtbqYKjTFtNF2
	 1AbwhHDPW5faT7LkJEtBAOT++CQD6szIsz8sjMtLZrHOR1OYMP/JANsb0JLZ+5L5aDysm
	 +z7O+8HFHTvv2Sa/P72e9IYT8nnkHhIcyt6m6X54eF3/EABneM9lQJMP6Y2KXk53vmmD3
	 Jbb49mKGye4SUtBQ056zRTSkd7OYnurFwM2S0PrrucoQAtgFbJsOAQEkUUDyC1jmmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585956;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pI2Ae50jRzUmjt6xIolS1PW51fVI9gLWij+uuMLw2q4=;
	b=sfn7GxbOYvsao+OJr5Sf8iGsy6iy1Br3xTgTdJz9MXWjNygG03bYhfRxcq6MqWjWdCAn
	 kE5W3+fGFdm+rfJtR3hTE5nTpH8vGjIpiroZYD6mejRro4pd0RhcAdezGDAaGTd0KYNmu
	 57Kkra5woVWR0u2I1YjBTPjHZ/YthWVMP/3/KWc/0ONmNH71lzxm7e6Tlx0Rr2/Oa6G/p
	 0LK8jQgxGQYi42D+yO892M7ab8DTLbVJuLQP7qtJjcgdqoV9Bs3+KYrTX4QnHv+WFJBkW
	 KaM/obucV3MD9FZ6kmvUScIZIieYIxxLJtC33L3MsW2nKh5F+A4yCx1MvI/iHh38MGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AVLRFVmq;
	arc=none smtp.remote-ip=91.218.175.40
Received: from mta0.migadu.com (out-40.mta0.migadu.com [91.218.175.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35A7606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AVLRFVmq
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GkAQWcBimpfEIvriUnONqdmiWI/cOdcYoNSrHlL+mOU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797585952; v=1; x=1798190752;
 b=AVLRFVmq1CB+myBRO0WkFtlIN45+1zxHxz3T0n+quS5AMjlBU25GthjkZ7e5r0OxTZ0H46jn
 kgurpyb1JOBMvlFNP6X/TFTdcMmEtTa77J2+X9aYHsvO4q2POhQkMFi9Tz83UZf0nA3K8MykPG7
 PgzK2p8aW6AHSJlF1ABJfl5o=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a09ab2029b6b23cd;
	Fri, 18 Dec 2026 09:25:52 +0000
X-Mizu-Trace-ID: a09ab2029b6b23cd
X-Migadu-Flow: FLOW_OUT
Message-ID: <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
Date: Fri, 18 Dec 2026 10:24:59 +0100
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
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>,
 "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>,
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
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/18/26 10:07, Mukunda,Vijendar wrote:
> 
> 
> On 12/18/26 08:50, Liao, Bard wrote:
>>
>>> -----Original Message-----
>>> From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>>> Sent: Friday, December 18, 2026 6:53 AM
>>> To: Mukunda,Vijendar <vijendar.mukunda@amd.com>; vkoul@kernel.org;
>>> yung-chuan.liao@linux.intel.com
>>> Cc: Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>>> kernel@vger.kernel.org
>>> Subject: Re: [PATCH v3 08/11] soundwire:
>>> generic_bandwidth_allocation: fix
>>> hwidth for skipped block offset
>>>
>>>
>>>>>> The hwidth computation in sdw_compute_group_params() used bare
>>>>>> payload_bw when calculating the horizontal columns required for a
>>>>>> stream group. The generic transport programming starts payload block
>>>>>> offsets from block_offset 1, so offset 0 is skipped. Without
>>>>>> accounting for that skipped offset, some frame configurations can
>>>>>> program an hstart/hstop payload window that is too narrow.
>>>>>>
>>>>>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
>>>>>> the ceiling division to account for the skipped slot. Also skip
>>>>>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>>>>>> and skip groups with a resulting hwidth of 0 to avoid emitting
>>>>>> an invalid hstart/hstop range.
>>>>>>
>>>>>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation
>>>>>> algorithm")
>>>>>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>>>>>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>>>>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>>> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
>>>>> series? This should be pushed first as a separate fix, no?
>>>>> At the very least Intel folks should test this...
>>>> The fix was kept in this series to avoid a merge ordering risk.
>>>> If posted separately it could be delayed pending Intel review
>>>> while the AMD ACP7B/7E/7F patches land first; since the AMD
>>>> bandwidth allocation path depends on this fix for correct
>>>> hstart/hstop programming, that would leave AMD in a broken state.
>>>> Bard Liao is already Cc'd for Intel visibility and testing.
>>>>
>>>> The concern about placement is noted — we can move it to patch 1
>>>> of the series to make it more prominent for non-AMD reviewers.
>>>> If the maintainer prefers to take it as a standalone fix and can
>>>> ensure it lands before the AMD patches, we are happy to split it
>>>> out instead.
>>> Bard, can you please take a look?
>>>
>>> It'd also help if there was a more detailed description of broken
>>> configurations. Wondering if this comes from the use of 12 MHz which
>>> results in odd frame shapes?
> The root cause is the 64-row frame geometry used by the 49.152 MHz
> clock family. The boundary condition (sel_col x payload_bw exactly
> divisible by full_bw) is met at standard sample rates and common
> channel/bit-depth combinations, making the fix necessary for correct
> operation on AMD ACP7B/7E/7F hardware.
>> My guess is that the 64-row frame shapes added in patch 10 could also
>> hit this. For example, with 24.576 MHz and a 64x8 frame, a 48 kHz
>> sample interval is 512 bits, so one column gives exactly 64 bits per
>> sample interval. A 2ch 32-bit stream has payload_bw = 64, so the
>> current code computes hwidth = 1, but since the payload starts at
>> block offset 1, it needs offsets 1..64, one bit more than the window.
> Exactly. The failure is observed on AMD ACP7B/7E/7F with fixed
> 64-row frame shapes across the 49.152 MHz clock family. For each
> supported bus clock frequency the dr_freq and frame shape are:
> 
>   12.288 MHz bus -> dr_freq 24.576 MHz, frame 64x8
>    6.144 MHz bus -> dr_freq 12.288 MHz, frame 64x4
>    3.072 MHz bus -> dr_freq  6.144 MHz, frame 64x2
> 
> For a 2ch 16-bit stream at 96 kHz (payload_bw = 32 bits/sample),
> all three configurations hit the same boundary:
> 
>   12.288 MHz bus (dr=24.576 MHz), 64x8:
>     full_bw = 24,576,000 / 96,000 = 256; bits/col = 256/8 = 32
>     old: hwidth = ceil(8x32/256) = ceil(1.0) = 1
>          1 col spans slots 0..31; payload at BO=1..32 overshoots
>          by one slot -> audio corruption
>     fix: hwidth = ceil(8x33/256) = ceil(1.03) = 2  OK
> 
>   6.144 MHz bus (dr=12.288 MHz), 64x4:
>     full_bw = 12,288,000 / 96,000 = 128; bits/col = 128/4 = 32
>     old: hwidth = ceil(4x32/128) = ceil(1.0) = 1  -> same failure
>     fix: hwidth = ceil(4x33/128) = ceil(1.03) = 2  OK
> 
>   3.072 MHz bus (dr=6.144 MHz), 64x2:
>     full_bw = 6,144,000 / 96,000 = 64; bits/col = 64/2 = 32
>     old: hwidth = ceil(2x32/64) = ceil(1.0) = 1  -> same failure
>     fix: hwidth = ceil(2x33/64) = ceil(1.03) = 2  OK
> 
> In all three cases bits_per_col = payload_bw = 32 exactly, so the
> old formula lands on an exact integer boundary: 1 column provides
> slots 0..31, but the payload at BO=1..32 requires slot 32, which
> falls outside the window.
Humm, I don't quite get why the offset would be set to 1 by default. In
all my simulations I only used a non-zero offset to deal with specific
channel mappings or corner cases with streams having different
bandwidths. An offset of one was only used for PDM, never for PCM.

For 50 rows 24 bit data the assumption was that we'd use one column and
have two unused row48 and row49. If we use an offset of 1, then we'd
have an empty row0 and an empty row49, that doesn't sound right. Bard,
can you check what the hstart/hstop/offset are for typical uses?

Wondering if it's an off-by-one error we never detected?


