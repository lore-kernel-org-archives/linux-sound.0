Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860344;
	b=nf79VMQe5xxOf6TVffhPVcIN39V+N/jeO2QqaYBgcR+UdvBgFUGkQMeooFBtgulqSEV/
	 9l0ItB+XssUzl31aJzeSDYCTNjr+VfYzMRGPwlluQr5rP0EZJ63ZN10/QNVNkzfFMIgaD
	 u3u/4BQUVXAepIHdBPowy1dYUg/S9iUst9N40fp/TH2TdpmnmG7W41nGwn/WM80iqnzY5
	 NXRGkxZauuchq+HvcuaVqdbUjXfBel4SKFzomoJG22h8nW8PeMUShf9b7TknI0JeMmLO/
	 PzhD8rE37NyuwwRwAkNOy8QsAws5q3OnwJ4jGwYDnW/hdMjiiEeAol3TPc3855m7CRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860344;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yvfr6lZ4RkD0v1j+9f/+/V569ffz009ksSzRgWWukTY=;
	b=n8qwz5lCSWWD8nDBN22snzcpjLvFlEYkC5pxIa0Tp9cpcLfR4/QQ8xeiTCd3tw61yMHh
	 tGgOvm1rH5XnzZj4sSJ4ef6mCWV25uHWSxZb4exPMtuTo/6J0apWcMCqoc7buQRDnCux7
	 2qzr3v+vaubX68mR8G0utpr8d0KXBTNrEa3a3rmCp9nPKDw2s646qjEZnyMPG0DUMcx5R
	 4wvO3/jUYzt47jKhQs5plt7PsBIdP/iQk1lDl7WhbRTFdlTmMdH2stpi08Lbe9LDfbFjS
	 QGkUjGnaEWaH9JCV/nrLIoVWOfd2Z/FFTcTO4j1V+rMcWDPBAhS2XagHpy44uKAeD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Eg0XS/uv";
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74D7606A68F
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 13:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74D7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Eg0XS/uv
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JHge353ypqoXBD7ETK8J2liIwV6tng6vhVfI3OCWmNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797860341; v=1; x=1798465141;
 b=Eg0XS/uvmCADRk5KmZHaN2evch1Ye7hRSPWScB9AQM6ohhKmCMCCycuHXLHDDZVgZCTk3Wbi
 cYRYwYDKkAQuSpldw2aQcxTFlTHCzVCwIG12cNXw921uhdFAWk9cPlhLxQQM5j0TIVHT7/dpa3o
 Dz5cMz3nA5HwYgl/2WlOefLY=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ad6c37c4a466402;
	Mon, 21 Dec 2026 13:39:00 +0000
X-Mizu-Trace-ID: 7ad6c37c4a466402
X-Migadu-Flow: FLOW_OUT
Message-ID: <68cee6bf-00c1-4d10-8f9f-020b16683be2@linux.dev>
Date: Mon, 21 Dec 2026 14:37:10 +0100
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
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
 <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <4c4c6611-29b8-442f-8f45-54e7612ca830@amd.com>
Content-Language: en-US
In-Reply-To: <4c4c6611-29b8-442f-8f45-54e7612ca830@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>>>>> In all three cases bits_per_col = payload_bw = 32 exactly, so the
>>>>> old formula lands on an exact integer boundary: 1 column provides
>>>>> slots 0..31, but the payload at BO=1..32 requires slot 32, which
>>>>> falls outside the window.
>>>> Humm, I don't quite get why the offset would be set to 1 by default. In
>>>> all my simulations I only used a non-zero offset to deal with specific
>>>> channel mappings or corner cases with streams having different
>>>> bandwidths. An offset of one was only used for PDM, never for PCM.
>>>>
>>>> For 50 rows 24 bit data the assumption was that we'd use one column and
>>>> have two unused row48 and row49. If we use an offset of 1, then we'd
>>>> have an empty row0 and an empty row49, that doesn't sound right. Bard,
>>>> can you check what the hstart/hstop/offset are for typical uses?
>>>>
>>>> Wondering if it's an off-by-one error we never detected?
>>> On AMD ACP7B/7E/7F there is a hardware constraint: transitioning
>>> block_offset from a non-zero value to zero on an active stream is not
>>> supported. When this transition occurs — for example when multiple
>>> streams are running and one stream is closed, causing block_offset to
>>> be recomputed to zero for a remaining active stream — data loss is
>>> observed on that stream until the next SSP frame is issued.

Erm, really? That doesn't sound right, sorry.

1. Bank switches with multiple streams are supposed to happen on an SSP
boundary, which is the point where it's safe to do those register
changes. This is very important when the streams don't share the same
frequency, number of channels and word length.

2. the block offset is in a banked register, and in theory it can take
any value between 0 and 255. I don't quite get why the change to a
non-zero value would cause any issue - unless you modify this register
without the bank switch procedure, in which case the spec says 'you are
on your own'.

>>> Using port_bo = 1 as the floor prevents this non-zero-to-zero
>>> transition from ever happening during stream management. This is an
>>> intentional constraint, not an off-by-one error.

with all due respect, I can't think the hardware folks actually looked
at this algorithm which set port_bo = 1 - when all simulations shared in
the WG and examples in the spec *never* use such an offset.

>>> Given that BO=0 is excluded, the payload for a stream occupies
>>> BO=1..payload_bw across the allocated columns. The original hwidth
>>> formula ceil(sel_col * payload_bw / full_bw) provides exactly
>>> payload_bw bit-slot positions (0..payload_bw-1) when sel_col *
>>> payload_bw is divisible by full_bw, leaving position payload_bw
>>> unreachable. The fix ceil(sel_col * (payload_bw + 1) / full_bw)
>>> is correct for AMD hardware.
>> Thanks for explaining the hardware constraint.
>>
>> However, port_bo = 1 has been in the generic allocation since it was
>> added in commit 9026118f20e2, and it was written for Intel. If I
>> understand it correctly, your existing platforms don't use the generic
>> code but amd_sdw_compute_params() with your own port_offset_map. So
>> the initial offset of 1 was not chosen for the ACP7B/7E/7F constraint.
> This needs a correction. ACP63, ACP70, ACP71 and ACP72 all use
> amd_acp63_sdw_compute_params() with a dedicated port_offset_map and
> do not call sdw_compute_port_params(). ACP7B/7E/7F is a new platform
> family introduced in this series. amd_acp7x_sdw_compute_params() calls
> sdw_compute_port_params() directly, making the generic hwidth formula
> and port_bo the active code path for ACP7B/7E/7F. It is the first AMD
> platform to use the generic bandwidth allocation algorithm.
> 
> The +1 in sdw_compute_hwidth() is required for ACP7B/7E/7F. When
> sel_col * payload_bw is exactly divisible by full_bw, the old formula
> produces an hwidth that covers slots 0..payload_bw-1. Since ACP7B/7E/7F
> starts payload at BO=1, the payload occupies slots 1..payload_bw and
> slot payload_bw falls outside the hstart/hstop window, causing audio
> corruption.
> 
> Your suggestion to make the initial block offset explicit is a good
> improvement. We will add initial_block_offset to struct sdw_master_prop
> (default 0). ACP7B/7E/7F will set it to 1 in amd_prop_read() to
> enforce the hardware constraint that block_offset must never transition
> from non-zero to zero on an active stream.
> 
> sdw_compute_hwidth() will use initial_block_offset instead of the
> hardcoded 1:
> 
>     ceil(col * (payload_bw + initial_block_offset) / full_bw)
> 
> _sdw_compute_port_params() will replace port_bo = 1 with:
> 
>     port_bo = bus->prop.initial_block_offset;
> 
> For ACP7B/7E/7F (initial_block_offset = 1) the fix is preserved.
> For Intel and other managers (initial_block_offset = 0) the original
> formula is restored.
> 
> Bard, are you okay to go ahead with this approach? If so we will
> post v4 with this restructuring.
>> Since the constraint is specific to ACP7B/7E/7F, would it be possible
>> to handle it on the AMD side? For example, the manager could provide
>> the initial block offset (0 by default, 1 for ACP7B/7E/7F), and the
>> hwidth calculation could take that offset into account instead of
>> always adding 1. That way the generic code can start at offset 0 for
>> the other managers, and AMD still avoids the non-zero to zero
>> transition.

I would respectfully ask that AMD confirm that all bank switches are
done on an SSP frame boundary and double-check what happens if they use
an offset of zero with a bank switch done on an SSP frame boundary.
