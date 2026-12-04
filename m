Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405251;
	b=Um0339gkDEft+IkpkRpfrMEkQCrDkzgaw1gkYSO8ibUeY954fMJqwByQDH4rcOge/TNA
	 W+UxGBwGPIIXLmuch8FmK5ahNrGYWnE12g9bOhbVmEsKzIFQj+EhD0qpcMM4zv1MJYst1
	 hKTtrM+Y99XclV1Gq5rLSq4Rqy5bv116IeZ1p2oDjIlWKLGxtMucsgiv4v9bas/cgV1u9
	 ZT3lNyCAagZAQvv7ruValxCzNxtx95PU0EirH30/Emu/T2YpVy7gajzVXZTUoCIGHjkNp
	 dia+Fl3PWrvRGU8wn5IcYhrqAuteKgKCJdW8FW8dvjB+m4ScrA5tj/8pei5MmFk8X7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Organization:MIME-Version:
	 Content-Type;
	bh=j3KZvnNr5drNEWNfyfUPR5AG8Rf8tXAry6pBPlp3bFM=;
	b=Sg9XgVVLbBHxQoNRhPbnWV2s1o+4KAAZsL7+T7FKzcsPzh7ww748/lVty/KpRRvxK15R
	 QM30HKGfCplHRKvJXLBDu0RWu+fsRuijuvHgMzdQ/3ceZoRgAkI8kUnKeaO4s7pzhwX0n
	 kYnF1Dve1PyxKq1DHLBrbBRsTx8P4lHw12p6XxV7xo/uwr0AHLGdcBAxQhojy9+ZjsvXl
	 a0Ujn3LA1zM++W+QbTlJr9AXCz9zNRkXfgTS7vU+fB5revJzn2tE0T4A7l5jefafXVaeW
	 p78EIw25kRTmEgr5rVP2Cs8czDtFoRoy4umQs8V9/W/61ea4nQaQ2Bb8VHZ/Kmk59Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ftLLXtbv;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CB5606A6A1
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 17:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CB5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ftLLXtbv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405249; x=1827941249;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=j3KZvnNr5drNEWNfyfUPR5AG8Rf8tXAry6pBPlp3bFM=;
  b=ftLLXtbvsY+JdBzLHPZlPCV01pauKva1JM7atcZbsVMwnUKUEolN31om
   zYN0U9IDSyse9KaxUo/RJfgOggIwZvcv/UDK7lM8t0L/pSVxTLOGM1Pmo
   lyAb9zODG9TNffktvlZ95KvLx1ORHee6OEgD0y5uZNkanW9YrDUCD0+Re
   ByFVR3UPq2eFKP4S6Z3MTLMvynxPy6apVN77liwULi1YVVFBs5rqM9P6S
   ajZV83FswV6by4i5aj7WqsUH7wIJ+aDwW3OUbZXuhMfpHbq9DN5cqhbC2
   0/jf8rEpJrsfYTPHEIjRTAwMfTZormNhEgn0vOruH7yejGLMT05vG1n9D
   Q==;
X-CSE-ConnectionGUID: HD97Jxv+TcGfI//2yqf6Aw==
X-CSE-MsgGUID: r19JQGJeSHCVdaiORJjSnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5367829"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5367829"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:27:23 -0800
X-CSE-ConnectionGUID: +I9sbI+GRguG42VgpTYN0w==
X-CSE-MsgGUID: unNiv6OnT5StGOvgk9BaZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13927427"
Received: from ettammin-mobl2.ger.corp.intel.com ([10.245.244.248])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:27:22 -0800
Date: Fri, 4 Dec 2026 19:27:09 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Yogesh Gaur <yogesh.gaur@intel.com>
cc: Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
    Jaroslav Kysela <perex@perex.cz>, 
    Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
    Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH 2/2] ALSA: hda/hdmi: intelhdmi: Request resume when
 skipping ELD notification
In-Reply-To: <20261204121330.785676-2-yogesh.gaur@intel.com>
Message-ID: <219505ae-1ace-663f-5391-00bdda32c1dc@linux.intel.com>
References: <20261204121330.785676-1-yogesh.gaur@intel.com> <20261204121330.785676-2-yogesh.gaur@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7 02160 Espoo
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hey,

On Fri, 4 Dec 2026, Yogesh Gaur wrote:

> When intel_pin_eld_notify() skips a notification during system suspend
> or hibernation, the jack state is not synced after resume unless silent
> stream is enabled, because relaxed_resume is set. A monitor plugged in
> while the system sleeps is then not reported.
[...]
> --- a/sound/hda/codecs/hdmi/intelhdmi.c
> +++ b/sound/hda/codecs/hdmi/intelhdmi.c
> @@ -163,12 +163,14 @@ static void intel_pin_eld_notify(void *audio_ptr, int port, int pipe)
>  	pin_nid = intel_port2pin(codec, port);
>  	if (!pin_nid)
>  		return;
> -	/* skip notification during system suspend (but not in runtime PM);
> -	 * the state will be updated at resume
> +	/* skip notification during system suspend and hibernation (but not
> +	 * in runtime PM); states would be updated at resume request
>  	 */
>  	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND ||
> -	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE)
> +	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE) {
> +		codec->acomp_requested_resume = 1;
>  		return;
> +	}

thanks, looks good. This aligns behaviour with other hdmi codec variant
(added in commit c0933934d5d9 ), so seems good:

Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>

If you need to respin for any reason, you can additionally fix the code 
comment style (Andy Shevchenko noted this).

Br, Kai
