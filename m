Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119323;
	b=mJGUqSNWFxrepNSSPb2ZSHq3LsF42vUkUzGzeXyFrIAnOEtpgA+GdJ6zfc6mluqGPp90
	 S/fM8TGK7m0e//kVDokzngi9/axZLIoxe/TExg9LKV6mNGQI+D39huDR2ZO+ZoIj7JvgI
	 2Jmd4NuiVd9MeIclk3lq8EPb1q/yx/fFaFqZjnBu3jWoHOnunoU405dOznOFJl9Gt4XLt
	 Y0Vc76ErCI7Sn709fRMEGUo5fBTNrGiDKLAqiEATiWoHhRVy4jY3n4ZgaETGcPJsPiqc8
	 50m9Fnk/iMuY8Tar4b8kmBYFmNfBTSuhXiuhEVhJrChheYc2SiWUkE29dBVbXDeKrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=Zsk7CX3Q7kmt3tb3ANw0L4lzqqRXoDk0Javzp1LWY/g=;
	b=iKtarUSNgceYQURakAEJw8khSCKJ7aeophGuxVSX/OvqYUFm//EstGaO6aK3bQz0zrvH
	 U9PWsA9wT0hwEh6/iqwlfmDz/dlAEn/qfkwV0CQhZ407wcxMmn/MfhWncDvouGCCTiRrm
	 eEnxAuxl+3qjYIZ5+0tZ2m6HxNui73Qj4NVSPC6UJt6DFLFrYrmPFduMdDuNlGNx7c8e0
	 WoIJhI5tiNJ/j5EYImUGWGIW9o5kIP9UBObIA+bWxsmcoM//7D2OV0Au/eEekZ2eJ9CWb
	 Rqb2CLUh2VVjNbvsegbnvpgLAo7t74CZTvPo4eovVJ1BnJU/3A1lnGsr+tmkBpa0OdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=KOjsbFCR;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38425606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38425606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=KOjsbFCR
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdxJ76ytlz8Dq8;
	Tue,  1 Dec 2026 11:01:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796119320;
	bh=2+iw9nqoPVmmxpkBd7Fz7+UGJn8vEamxZEZgGN831lM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KOjsbFCRH94/fHs6DVfCJo2heX8YmpA1udXFymXzaPgY8SWqDzE5VVUYydi+qEhEy
	 6ejDOAmMNXBl59JWv0J7CdjylBjyQKgZLlAiGdzl4iREcbsK6cxtTgJibaxBpKWYtW
	 DvQX0lkc73eG3dzqq9SEwIiIQA4syCHJsGIHmExSFajUUBW9vvqTNUACFJn/2LTILV
	 ptSvVjDrxc5WP8WVU/KCHIf340FSa/+BRuRhzMOYJ7X4mQ3al1AuFNzeNMJaSdPvwi
	 5YI2Sf08s0pBFogmlbcH7zI6AatS8UuOHuSs6Z4V0HA3j9YdQsu6oSa+WdfbKwXfFb
	 f+bmzFh0VGr1g==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdxJ76F1fz8Dy3;
	Tue,  1 Dec 2026 11:01:59 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jdxJ70W6Tz8sgw;
	Tue,  1 Dec 2026 11:01:59 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id AA8845FB34;
	Tue,  1 Dec 2026 11:01:51 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <c4761d74-da8b-4266-9d40-532486cee828@leemhuis.info>
Date: Tue, 1 Dec 2026 11:01:48 +0100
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
Subject: Re: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware
 download status check
To: "Xu, Baojun" <baojun.xu@ti.com>, Mark Brown <broonie@kernel.org>
Cc: "Ding, Shenghao" <shenghao-ding@ti.com>,
 "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>,
 "antoine@montane.tech" <antoine@montane.tech>,
 "andrey.golovko@gmail.com" <andrey.golovko@gmail.com>,
 Lee Mann <leepaulmann@gmail.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "matthew.schwartz@linux.dev" <matthew.schwartz@linux.dev>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <4d940e83-a3cc-4b2c-8f1f-9a4ce67c1f89@leemhuis.info>
 <20261113124358.11823-1-leepaulmann@gmail.com>
 <52ec243f-5d13-4260-86cf-57800e1b887a@leemhuis.info>
 <075d49a5-8595-4fc2-9180-b7e98a4dfefb@sirena.org.uk>
 <8e3ca22e2bbf4cfcb6b807d5f1c3b058@ti.com>
 <6b3731f3-688f-4572-8dff-be69d4e66b54@leemhuis.info>
 <3a7685b52ad14928828ff36f717b9440@ti.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <3a7685b52ad14928828ff36f717b9440@ti.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179611931216.258142.2281547877974853072@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: AA8845FB34
X-NC-CID: xxSChou3J5QZqSt0aGmIfCGtM/XMkNZjWaXGjLONHmBrhx3221Y=

On 12/1/26 10:51, Xu, Baojun wrote:>>
________________________________________
>> From: Thorsten Leemhuis <regressions@leemhuis.info>
>> Sent: 01 December 2026 00:36
>> To: Xu, Baojun; Mark Brown
>> Cc: Ding, Shenghao; Holalu Yogendra, Niranjan; antoine@montane.tech; andrey.golovko@gmail.com; Lee Mann; pierre-louis.bossart@linux.dev; matthew.schwartz@linux.dev; linux-sound@vger.kernel.org; regressions@lists.linux.dev
>> Subject: Re: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware download status check
>>
>>
>> On 11/23/26 16:42, Xu, Baojun wrote:>> From: Mark Brown <broonie@kernel.org>
>>>> On Mon, Nov 23, 2026 at 12:24:40PM +0100, Thorsten Leemhuis wrote:
>>>>> On 11/13/26 13:43, Lee Mann wrote:
>>>>>> On 11/13/26 13:07, Thorsten Leemhuis wrote:
>>>>
>>>>>>> But if not: Lee, does a revert of the culprit fix this?
>>>>>> Yes.
>>>>
>>>>> Hmmm. After more than two weeks still no reaction from Baojun Xu so far
>>>>> afaics, neither here not in the ticket mentioned below. Lore also
>>>>> doesn't find any other messages from Baojun Xu since early Nov.
>>>>
>>>>> Mark, do you know how to bring this to the attention of the right
>>>>> developers? Or should we just revert the culprit for now?
>>>>
>>>> I've got no better way of contacting them than anyone else here; if
>>>> someone wants to submit a revert explaining the issue...?
>>>>
>>> Please accept my apologies for the late response. Unfortunately, the patch
>>> failed to function correctly on my 4-AMP platform, so I have reverted the
>>> changes. I am currently looking into the matter and will provide an update
>>> shortly..
>> Xu, Baojun: did you submit some update or a revert? A revert really
>> seems to be needed here, unless there is a simple fix that can be
>> quickly reviewed.
>>
>> Or is this change your submitted earlier today supposed to fix this?
>>
>> ASoC: tas2783-sdw: ensure PM runtime active to fix no sound issue
>> https://urldefense.com/v3/__https://lore.kernel.org/all/20261130000912.492-1-baojun.xu@ti.com/__;!!G3vK!Wc1gyNWwooNzB1Jl3l0mNxqRRfWY4lK-M5gTEwaf9LpUhV5Ww10wSpi8_vqNRRaLwJl_9Npw2M2ayJVAeEQPFGCj$
>>
>> But it lacks a Fixes tag, so I doesn't look like it.
> 
> This is another patch addressing the no-sound issue after several reboots.

FWIW, fixing regressions should normally be a priority over other kernel
work afaik.
> Regarding the revert patch, I don't have an HN7306 on hand, but I tested
> it on my side across 2 4-AMP platforms (Cashmere-A (0x103C8EF5), Sundae
> (0x103C8F6D)) and 2 2-AMP platforms (Koki-A (0x103C8EA2), B5605CAA (0x104335E1)).
> All results show no sound from the right speaker after applying your workaround.
> 
> I suspect something may be off in the BIOS settings — could you help share
> your ACPI BIOS dump?

I can't help, as I'm not affected; I'm just here to ensure regressions
are fixed in the time they are supposed to be. And this one takes longer
already than it should. So please just send a revert, and then work out
the problem + a solution with the affected parties. Then resend an
improved change (or reapply the culprit with a fix right afterwards).

FWIW, note that the GitHub ticket mentioned earlier in this thread
somewhere IIRC pointed out a solution for the problem (if that one is
correct is a different story). Just please just send the revert for now
and look into that afterwards.

Ciao, Thorsten
