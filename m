Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518770;
	b=pMlEfR4aILlLT+46A3fcwTkraYy7JsJtHNtbhxF/lQObtJcywWDSRE5nfL9gHUXfQosk
	 lcic/x9mPNmgaNtPlyoFhL48TMQv7L+Dv95ZEOtBuPfaaTrV+gPTRfZ59zzYIakS8Gg33
	 g0V/yPKyodgwNDVT2fBlyCCWTU2s1tXM4qQ2XE0K9+WwkTWvR6zditMMU9ufR6HjBUcoW
	 f6f+f97mc4Qis7+x2Z/8RA8HExLi3W3KiYZl7cz76nw5E2HX+h2iEfaHR9E/ahayQbPHb
	 FSFkCWoy9VgzFLyzQ6ka3XJ/F5i33WpX5dPY1gSoryfgO7T/OKhXTb5ev1cW/r5MRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518770;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PMVNuxBvlYmwvPDjKVnpjcrQKOtnyg6DfRvjDAVW6TQ=;
	b=3u6ABjVoYs2Shc7sbdnFaBbRe3OY8j0GVTvyirxDCr8zvwqR9XbFS1jbsq75IMXshCqd
	 FnLaZH4fVfxCjKXUHapHeTh4WI5KYaX5Rl11onBFDYyNL7h+LAqxd121Yup7YSWmLHrs2
	 rDtdI4WZ2yt9FgVVW1rhxfv+U2I9pMUq/n+jP0KfkdD5CLQontktSwonyJy340hxNDX1X
	 aNQMIIMrk14N/GY1b14l/bGgaVFWvPJORxVFkv1uRt8CFsz10BT42fYvsgk04ciFkI2w3
	 AxDUMu+SU82YJkej6qh9z3azK4mefGk3M40X3sOHm2QvJ8qo+K5oIsLCS7vPcjpUnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q1VBv5zp;
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E9F606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E9F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q1VBv5zp
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Kn0ubJ+a61w9UKerVDbfgFUigKnzdWgAVQinJ5Llf5U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518768; v=1; x=1798123568;
 b=q1VBv5zpaYlxTXqkYTXmwQ9no5SXVXvv7K/DuXjr2X5OGudCWfn/wLrKmFQYcgX++AJy9v3m
 4xxg83d/nLVSpG6XhlFfA+UHtLKUmMvv5MXyHkdmRxT2CIIC6oHco/Y27MXlpv2Cb3O3mXNzJUb
 IL9q3X+WpN26Tchyokwrrsx4=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1532fff2eccb0080;
	Thu, 17 Dec 2026 14:46:08 +0000
X-Mizu-Trace-ID: 1532fff2eccb0080
X-Migadu-Flow: FLOW_OUT
Message-ID: <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
Date: Thu, 17 Dec 2026 15:31:44 +0100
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
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:15, Vijendar Mukunda wrote:
> The hwidth computation in sdw_compute_group_params() used bare
> payload_bw when calculating the horizontal columns required for a
> stream group. The generic transport programming starts payload block
> offsets from block_offset 1, so offset 0 is skipped. Without
> accounting for that skipped offset, some frame configurations can
> program an hstart/hstop payload window that is too narrow.
> 
> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
> the ceiling division to account for the skipped slot. Also skip
> groups with zero payload_bw before calling sdw_compute_hwidth(),
> and skip groups with a resulting hwidth of 0 to avoid emitting
> an invalid hstart/hstop range.
> 
> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation algorithm")
> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
> Tested-by: Deep Harsora <deep.harsora@dell.com>
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
series? This should be pushed first as a separate fix, no?
At the very least Intel folks should test this...

> ---
>  .../soundwire/generic_bandwidth_allocation.c    | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/soundwire/generic_bandwidth_allocation.c
> index 214a1be6c33e..b400f4c6cd5c 100644
> --- a/drivers/soundwire/generic_bandwidth_allocation.c
> +++ b/drivers/soundwire/generic_bandwidth_allocation.c
> @@ -15,6 +15,12 @@
>  
>  #define SDW_STRM_RATE_GROUPING		1
>  
> +static int sdw_compute_hwidth(int col, int payload_bw, int full_bw)
> +{
> +	/* Account for the initial skipped payload bit at block offset 0. */
> +	return (col * (payload_bw + 1) + full_bw - 1) / full_bw;
> +}
> +
>  struct sdw_group_params {
>  	unsigned int rate;
>  	unsigned int lane;
> @@ -204,6 +210,9 @@ static void _sdw_compute_port_params(struct sdw_bus *bus,
>  		for (i = 0; i < count; i++) {
>  			if (params[i].lane != l)
>  				continue;
> +			/* Skip inactive groups to avoid an invalid hstart/hstop range. */
> +			if (!params[i].hwidth)
> +				continue;
>  			port_bo = 1;
>  
>  			list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
> @@ -278,9 +287,13 @@ static int sdw_compute_group_params(struct sdw_bus *bus,
>  		for (i = 0; i < group->count; i++) {
>  			if (params[i].lane != l)
>  				continue;
> +			/* Inactive groups must not enter the hwidth calculation. */
> +			if (!params[i].payload_bw)
> +				continue;
>  
> -			params[i].hwidth = (sel_col * params[i].payload_bw +
> -					    params[i].full_bw - 1) / params[i].full_bw;
> +			params[i].hwidth =
> +				sdw_compute_hwidth(sel_col, params[i].payload_bw,
> +						   params[i].full_bw);
>  
>  			column_needed += params[i].hwidth;
>  			/* There is no control column for lane 1 and above */

