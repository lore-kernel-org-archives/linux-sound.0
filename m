Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548090;
	b=a4K+5DjY9VgZAlfbDEHKUzc05LzKyNywgTWE2k/JuvXFB4GD1mBzVw8lJyL6ezl0Ytc2
	 kqhDsDNiKFZIBfUt1vWbckCFaAWUL6w0NmV+NvxPJsp8evV+1XtaLNcKiJbKqCyGRCVtp
	 hFD8eB5m4FtZI4xpnLt/4PA1QXubGRg0Ygd2A0m/UgjYgqu5WjO48gcIKlX6+W3nfGUj0
	 vImLAmm03FreLy8Svo30n0PuKtn8CBmC885lQUd0t9yd+fB9hBoYmUyioiK0AE6aOo3zL
	 c/TC1YzJjuLL4pMq33NlB2lC1YwZ9wbaizQ/erno5mkmAFsFEZ0CByW6PWmG2SNaoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548090;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1Zvz/AwOMjAtSPHvDLEqGYTDIyRfUWUDOfsHxI1kfVE=;
	b=CIaQRetZ2ZxHH+48yqd3nDv4jz1q9iHfQ/rKgWaee63Ow94bqXHZGERrNExGwHo2xq5n
	 DOjJRVixJQpKJ3eTVFz4jN18thIuY4Nj7QXnQO3U6JdBpEo3OGh2drIYF5+sHosPwE8QH
	 irXjmzp5WRTj7lccd8NQNyQLGSZY0Qe0wcJDCm63R9eLWMj8AyPqKJY8gqipqYuu4rUWV
	 1czDK9YlHY0jl+9Ea9ianTAMi+0jGE7IxEb5N2Xxdy8MvBHQwMnGqM3XEAF3htXkJGmwJ
	 c/ZnCxf9Sz73C/93Qm4VQjLtORc0QQFoydHp6mkXvOGIb1Jan1DZ6JsNuuLwy0V/H6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NzT5V/C7";
	arc=none smtp.remote-ip=91.218.175.227
Received: from mta0.migadu.com (out-227.mta0.migadu.com [91.218.175.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CCF606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NzT5V/C7
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v6QdoMVb45tZ0AcEANT1K46/hW6ulTV226BK70ZWyq4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548088; v=1; x=1798152888;
 b=NzT5V/C70l+z8/VhAogiRlTdv5q6aD9NZdJm2nEuMIRNK8kT1a+eMqxmHTeDkfh3b/RlMbVY
 Bi79w19BNcNKrazTd5jMAkRNcdDE+ekydJdwstl497qJxg+KnQFDrprGjcP25NSAm30WtGNofYK
 HFIfOIMAnSOlB+11CoAlCnUw=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e19624cb1a0e975;
	Thu, 17 Dec 2026 22:54:48 +0000
X-Mizu-Trace-ID: 9e19624cb1a0e975
X-Migadu-Flow: FLOW_OUT
Message-ID: <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
Date: Thu, 17 Dec 2026 23:53:15 +0100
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
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org,
 yung-chuan.liao@linux.intel.com
Cc: Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Poojitha.N@amd.com,
 deep.harsora@dell.com, Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>>> The hwidth computation in sdw_compute_group_params() used bare
>>> payload_bw when calculating the horizontal columns required for a
>>> stream group. The generic transport programming starts payload block
>>> offsets from block_offset 1, so offset 0 is skipped. Without
>>> accounting for that skipped offset, some frame configurations can
>>> program an hstart/hstop payload window that is too narrow.
>>>
>>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
>>> the ceiling division to account for the skipped slot. Also skip
>>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>>> and skip groups with a resulting hwidth of 0 to avoid emitting
>>> an invalid hstart/hstop range.
>>>
>>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation
>>> algorithm")
>>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
>> series? This should be pushed first as a separate fix, no?
>> At the very least Intel folks should test this...
> The fix was kept in this series to avoid a merge ordering risk.
> If posted separately it could be delayed pending Intel review
> while the AMD ACP7B/7E/7F patches land first; since the AMD
> bandwidth allocation path depends on this fix for correct
> hstart/hstop programming, that would leave AMD in a broken state.
> Bard Liao is already Cc'd for Intel visibility and testing.
> 
> The concern about placement is noted — we can move it to patch 1
> of the series to make it more prominent for non-AMD reviewers.
> If the maintainer prefers to take it as a standalone fix and can
> ensure it lands before the AMD patches, we are happy to split it
> out instead.

Bard, can you please take a look?

It'd also help if there was a more detailed description of broken
configurations. Wondering if this comes from the use of 12 MHz which
results in odd frame shapes?

>>> ---
>>>   .../soundwire/generic_bandwidth_allocation.c    | 17 +++++++++++++++--
>>>   1 file changed, 15 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/
>>> drivers/soundwire/generic_bandwidth_allocation.c
>>> index 214a1be6c33e..b400f4c6cd5c 100644
>>> --- a/drivers/soundwire/generic_bandwidth_allocation.c
>>> +++ b/drivers/soundwire/generic_bandwidth_allocation.c
>>> @@ -15,6 +15,12 @@
>>>     #define SDW_STRM_RATE_GROUPING        1
>>>   +static int sdw_compute_hwidth(int col, int payload_bw, int full_bw)
>>> +{
>>> +    /* Account for the initial skipped payload bit at block offset
>>> 0. */
>>> +    return (col * (payload_bw + 1) + full_bw - 1) / full_bw;
>>> +}

that comment doesn't really help understand the fix, or what was broken
in the first place...

>>> +
>>>   struct sdw_group_params {
>>>       unsigned int rate;
>>>       unsigned int lane;
>>> @@ -204,6 +210,9 @@ static void _sdw_compute_port_params(struct
>>> sdw_bus *bus,
>>>           for (i = 0; i < count; i++) {
>>>               if (params[i].lane != l)
>>>                   continue;
>>> +            /* Skip inactive groups to avoid an invalid hstart/hstop
>>> range. */
>>> +            if (!params[i].hwidth)
>>> +                continue;
>>>               port_bo = 1;
>>>                 list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
>>> @@ -278,9 +287,13 @@ static int sdw_compute_group_params(struct
>>> sdw_bus *bus,
>>>           for (i = 0; i < group->count; i++) {
>>>               if (params[i].lane != l)
>>>                   continue;
>>> +            /* Inactive groups must not enter the hwidth
>>> calculation. */
>>> +            if (!params[i].payload_bw)
>>> +                continue;
>>>   -            params[i].hwidth = (sel_col * params[i].payload_bw +
>>> -                        params[i].full_bw - 1) / params[i].full_bw;
>>> +            params[i].hwidth =
>>> +                sdw_compute_hwidth(sel_col, params[i].payload_bw,
>>> +                           params[i].full_bw);
>>>                 column_needed += params[i].hwidth;
>>>               /* There is no control column for lane 1 and above */
> 

