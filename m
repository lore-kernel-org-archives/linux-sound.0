Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601645;
	b=rVnD9QspLGs88t+PWK/IS0K3UNuZca7zP0xx/fg1T2ylum7bg74qQh6TItnWhTG6llH0
	 h9Vt+HjF8ZaZdTJ7TaT8boq/GymlkDIflWi9tz7lwYIGqcB/6UadQAZ79JXZPnAHXzuub
	 fMsHkwye6FiptrRUDnnRlL2bVwpyBCWAbCYR8XXcSXlV306IEGzxiChHjz+fg5iW4WGRd
	 fkgmMv8Lh1rCAvBY6RCS9iTOWR7VB49d64qJpUtHt0V+WBkZdwL9My5r+cNF5IwHE482x
	 89gbE/bbTpg47DlLLjOCfjxWM/hzH9GjOuQhe9ieZul8RKFV4h9FiMLyzNgQA4I3wJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AgyPNJWzNupeWlWne+ZvrUjPNVD2lGr1tT/Pbm7Nplg=;
	b=Jd9wLo4Q6r6WRT49E/aDUBfeQjtIUJLsIQ2sgv8UO7lRuZngqZLMw0JZlFig7y5tj9i0
	 L/AjxXTT6L3ItcNd4F9m2t6OT8HNewTcCC0o7kw/bVJmiUm9PCcXoiiefVQrlIILfYxHt
	 q4tjaOEWKsPKDuTtcjrCs+VGW+e7VeNGFH2NFhGZOhVImGTMbXJH3IOmG+fEpPbah8MJi
	 xj+xGe3ySBFs8Is00S1S73eYV1AeSHfXpfh0HLaoHxw8WfWYM5uodpJWtgMSMwOJTj3HM
	 gld6Lc/i6oB35EKhW1FluiMVLQ8z/hGnQzR16GgyyPF5Yx3Eko5y4SXjPK4ufKcvl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtgPxe5C;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1639606A32E
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1639606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtgPxe5C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797601644; x=1829137644;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=AgyPNJWzNupeWlWne+ZvrUjPNVD2lGr1tT/Pbm7Nplg=;
  b=QtgPxe5CteRwAkWzoaZh8Qu+FGYRKh07R6hHtVY9eV1j93btE/Rnm27E
   omFB++O3nqIYHIpWnbD4emD15fTqH7SDJeypOYdvo9GdtptbTpgI2O2Lg
   20LaO9dI4eIq44a00WQF/AwtSU6P/pjujgHIfQPDtlliN3HjmghNnanWO
   G40breMk/95WHhnLCkcsjS9B1RYicT1FX2KlKR8ZT0P835PoVgfp0FEnh
   FTX7T9agHkKq7FcF2adGE1meNWxvHplauiUnrKYd5KPMP+yxXewzlX8SM
   q20pi2pL3cuQUpItsSCJMfDFioMHZyUfBWtfiQRhjZxopLjDsXTWPQJO8
   g==;
X-CSE-ConnectionGUID: 1cHQjPsoSD6Gxx8HpPYOAA==
X-CSE-MsgGUID: z4VdvC+GS36LJBoiMSrLMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6777441"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6777441"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:47:24 -0800
X-CSE-ConnectionGUID: 7k9LJT2xR5SzddD9WRHjFA==
X-CSE-MsgGUID: esPunDGBRkKBvBxynj8uag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18143221"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO [10.245.244.198]) ([10.245.244.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:47:23 -0800
Message-ID: <7469f388-8b48-43c0-b5d2-a0dcc18f44c8@linux.intel.com>
Date: Fri, 18 Dec 2026 15:47:23 +0200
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
Subject: Re: [PATCH 2/2] soundwire: dmi-quirks: Disable ghost rt711 on Lenovo
 Yoga Slim 7 14ILL10
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261218133856.28366-1-peter.ujfalusi@linux.intel.com>
 <20261218133856.28366-3-peter.ujfalusi@linux.intel.com>
 <sashiko-outbox-277812@kernel.org>
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-277812@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 18/12/2026 15:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soundwire: commit message cites non-existent SHA b2f7fdb7fb7c
> --
> 
> commit 09b324e3eab243eeaa9d42890155e2b14265cd6e
> Author: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
> 
> soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7 14ILL10
> 
> This commit adds DMI quirk entries for Lenovo product names 83JX, 83MC,
> and 83NM to disable a non-existent rt711 codec using the ghost_rt711
> table.
> 
>> The same laptop also ships with the DMI product names 83MC and 83NM, see
>> commit b2f7fdb7fb7c ("ASoC: Intel: sof_sdw: Fix DMI match for Lenovo
>> 83JX, 83MC and 83NM").
> 
> [Severity: Low]
> Should the cited commit be 17615e421611 ("ASoC: Intel: sof_sdw: Fix DMI
> match for Lenovo 83JX, 83MC and 83NM")?  The cited commit id does not
> exist in git history.

it is in Vinod's next branch, I thought it is still better to mention it
as reference.

-- 
Péter

