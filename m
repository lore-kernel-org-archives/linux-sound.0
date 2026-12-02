Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216816;
	b=BzYQ3+GRs+vfpAEV8Q7/jQG6Tc4lz7Jnss+qIgOOvkvpd7H0qXu2diSClhl6mdoWgvqG
	 LNceXojZKH9BNmLHRxJHdT6Uyg/l+KCpbuWoUb3RPIhxGT2Vxsv4yZ7UscRlJ1EPJ8LDX
	 Xvd6db4kUeaxOsno2Pe/pfi8JCkQQLGZ0Lh1LRHqUXgL6PaCYZm0uWm0PhpLdvWsdVCTl
	 Kvsz8rkQe6rq7QoayGJXfC4EirihSiWPef+2aA1k1P5yZ7xsl7WTLKn9bcESHnKCSD1OU
	 wZeKiaZ2eHTTq4tM1pHEfPoQVlDyGB5Ci1PurJIeUFT6/H2X2v3VFSoxDrrd8uvZ9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jIpjCQ9ORBid089jZes2YvDjN82BsBJzP2GomiC1p7k=;
	b=InhZq22v+T3MkVLwEaLmlDQsVPzR91cGX9KV2WqYNDO2aikdIswRkNhevwKnO/qZtrjw
	 uesaSwejvW1dL01167RSOL3ujaSkuWzPKeKCYyA1dW81T4H4NuEnI4wN7duvNKYMztvMk
	 c2F3MqfdigOqhNKZHI6H9ExIo8l8aolhnOBBRt34DLFoyNAiEr1Vnf5Z2u8j2plH257xu
	 utobcli9yQcsekQ9dSsDx5TF8E3bfObVYQCia9NmkLtuyfJvQ52+nkxjg9Zx0WzV1ST0Q
	 mwDGaY2oDpy9X5X6dleoVaubV55jheb3h+IUQQ62bcEAdzGds6dvTSWExOeN4Pb10hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkrozPtt;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6EA606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkrozPtt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796216815; x=1827752815;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=jIpjCQ9ORBid089jZes2YvDjN82BsBJzP2GomiC1p7k=;
  b=GkrozPtt7G0BrQda1hpd25Dg2bygjFBFyRUHF8n3RjJGmuAJfDW8GJ6q
   iBYA90lwDZZo7oH8z+Morgibss8TGmypX3ru4ULZsPRGanOsgjVfyeFxR
   GLFx516pGe9U//HmRmE3AMLN3mmaSjhYpeyDLgW6/aszdF+kVOxXAQCtN
   4R7jvyjOyR00GlwtwhCzQ+ED0kuWq/LduAOXJoyDjRO3zKFWOyq+qR3n6
   rhr2ujWofjoAZdrY2jjOJvLEUYyba3E8C4mRbcsq85icK09Exp/LZ0M7z
   H6bZrckRqC0ILgSdcVqHW5gLINw6a5C5kJr/gZh1+5wpkVHFVv8P1JnNp
   w==;
X-CSE-ConnectionGUID: 65X1u/vVSZW/5exv//ktZw==
X-CSE-MsgGUID: M32GDgPeR6u4ePzURYbmqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5143015"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5143015"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:06:54 -0800
X-CSE-ConnectionGUID: qSZtHHrVTya/YqW4sDTJtQ==
X-CSE-MsgGUID: DojV7JwQTKydsWNU83PA7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13616535"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO [10.245.245.113]) ([10.245.245.113])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:06:51 -0800
Message-ID: <5b92b80f-3765-49d3-8c9f-fbca208c70b4@linux.intel.com>
Date: Wed, 2 Dec 2026 15:07:35 +0200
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
Subject: Re: [PATCH] ASoC: SOF: Free pin bindings on widget setup failure
To: Haoxiang Li <haoxiang_li2024@163.com>, lgirdwood@gmail.com,
 yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com,
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
 Vijendar.Mukunda@amd.com, broonie@kernel.org, perex@perex.cz,
 tiwai@suse.com, chao.song@linux.intel.com, rander.wang@intel.com
Cc: linux-sound@vger.kernel.org, sound-open-firmware@alsa-project.org
References: <20261202121553.104928-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
In-Reply-To: <20261202121553.104928-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 02/12/2026 14:15, Haoxiang Li wrote:
> sof_widget_ready() can allocate input and output pin bindings before a
> later parsing or widget setup failure. Its error paths free the widget
> without freeing the bindings, causing memory leaks.
> 
> Release both pin binding arrays at the common error label.
> 
> Fixes: 3b3acedbd0f3 ("ASoC: SOF: Add support to parse pin binding array from topology")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Acked-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

> ---
>  sound/soc/sof/topology.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/sound/soc/sof/topology.c b/sound/soc/sof/topology.c
> index 4dcacafb9cdb..942f339d4ea1 100644
> --- a/sound/soc/sof/topology.c
> +++ b/sound/soc/sof/topology.c
> @@ -1631,6 +1631,8 @@ free:
>  	kfree(swidget->private);
>  	kfree(swidget->tuples);
>  widget_free:
> +	sof_free_pin_binding(swidget, SOF_PIN_TYPE_INPUT);
> +	sof_free_pin_binding(swidget, SOF_PIN_TYPE_OUTPUT);
>  	kfree(swidget);
>  	return ret;
>  }

-- 
Péter

