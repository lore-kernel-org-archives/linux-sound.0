Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948102;
	b=q0yLBb/EnbUCk5p0B4zkZP1GOo/n9iVLZWC83HKB+mflHwp0Gu5ivlnAgeVbhBD0fuac
	 Jjupe9GHF0bft/zEYWOYEqkNf0VPXXlNx1HjRK1kz08AQhAwqsq9XDYo4o0kaUOxis3bx
	 X4hvYO6u3FyYZ9+I6iL1nKR+ZdqnJ4DKrOukeWANAGLcNIVcTOhP/Khi5VdI5uQGiuVsp
	 aVtc7+A5y2+RDjQ3Gt5NE6sosJxuRhZ2rHIvHY5uP0Q+/krRe7zF8i47X/94CrfTROOxI
	 VQsA8Q9hbGDaHAgR5CZ9Zz5O8Ux9WsV+Y5uFppTXvd3t8GXbKR4q/QOI/xNtADwaTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948102;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UtxkFuLTdcuPgcGTCUr7BUD3UvgVmjLsn8KYxyKLMxw=;
	b=Jm8J3aTfg5YLt36mrpfuMOXZkIpJM/uVfHmfOL0E4X6ZUhUdMM3YI+cdx33in4TuuIlu
	 1qb4w9r3mHyXiwiePJ/Gssmq5KeuUbhu/TRpc7flsup0K9QyIhKQUMTTw0wQdvZKxoRNh
	 uB2JOJ25/PVVPdKuwv8cfSwiC8QSk6kXbvtMUMvoKBi+q9mVra2NslW5dtPz3MPczyf5p
	 ZAfiUl9Ezw+LOWMz/8rCiqFWGzQGvhU1EEE7D8pmnXo31gyRHEDAMC7/4u+qSgzMNf6NO
	 3+hDWFDvSta0whw6ZKXd3/DNkbKuUdDWUMTcv1MzkcwpNwp5lCQf+CjR+xMcbfvdD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J+kFeHIY;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D94E606A336
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 14:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D94E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J+kFeHIY
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tBZ1hxFzp4/+1h3/KwVaOfu/kLkv2YPMHqOWrGFL/8o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797948099; v=1; x=1798552899;
 b=J+kFeHIY44cALtT+Il3wKL4MWnBOA9s0MJv/8Q6kNilfaKZzWUqZfIesxUNZS0bN/Gyvo6wm
 09ZCQfX65drCmFadf3LZadhIK+hfertdt4ACL7st7KUKu6Na8yUrBzJmT5xcJeJbUxygVJqeOPg
 3+ljorQnnv9kiO0DRdkOVItM=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d494ea66179a3b79;
	Tue, 22 Dec 2026 14:01:38 +0000
X-Mizu-Trace-ID: d494ea66179a3b79
X-Migadu-Flow: FLOW_OUT
Message-ID: <07174ee4-ad3b-4d54-882d-1eb81782be63@linux.dev>
Date: Tue, 22 Dec 2026 14:58:07 +0100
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
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
 <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <4c4c6611-29b8-442f-8f45-54e7612ca830@amd.com>
 <68cee6bf-00c1-4d10-8f9f-020b16683be2@linux.dev>
 <df974bcb-f762-4e46-b708-4f1af0a7e6f9@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <df974bcb-f762-4e46-b708-4f1af0a7e6f9@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> I would respectfully ask that AMD confirm that all bank switches are
>> done on an SSP frame boundary and double-check what happens if they use
>> an offset of zero with a bank switch done on an SSP frame boundary.
> All bank switches on AMD platforms are performed at SSP frame
> boundaries. However, using a zero block offset is a known limitation
> on ACP7B/7E/7F platforms.
> 
> As discussed, we will add initial_block_offset to struct
> sdw_master_prop, defaulting to zero. ACP7B/7E/7F will set it to 1
> in amd_prop_read(). Both sdw_compute_hwidth() and
> _sdw_compute_port_params() will use this property instead of a
> hardcoded value of 1, preserving the existing behavior for other
> SoundWire managers.

sounds good, thanks for double-checking the hardware behavior.

