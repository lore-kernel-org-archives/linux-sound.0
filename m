Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634639;
	b=Wla/YAhpmxJsQF2ZZnlQIFy++zUZsq+7I2nO2RtCeRSex5woZkQ1egryj4IVAGUFEibF
	 r6dwQ7mNPLUX9Wplfk/PujOflfMr1foP/tZHzIIWQ9uSOhVJu9jRmX1e/YEN0SqZej1KF
	 PJEPJ2xo42eSEXlDCRhn7lijq/UObpfcaS54zG/41GixG6RSIVsXCloWZpaagG0YuZLw/
	 uOzCO7pYydlnvXdMN2iJtNJszyAdFsBvLyCtSems9PSdQiiWirTzy/98kx90417ajuhA7
	 NrI4DDPzoAXXqLdJA70/3TPieLZS9jZu9bttUBji8FpCm1TXJ42u6ojqSBsd3MlR6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Organization:MIME-Version:
	 Content-Type;
	bh=YaP40eGxlWmalwmXBipDxAnrIYA2y4afizJ/o8AQj4E=;
	b=sUeErM6BltuSslCt1S5HQhwymUW3wdoCL2a5Eud6K4tmMnTlqXuUkXsFGYtbOLqwS9LB
	 e93KdobUjFdgCdGNIUM7WPmMH60twW0JFUhMgstal+hH7jQ/AMkUAMq3eDvz9Jj9EPUr+
	 3roEUUaS8TGyEBglVxEYgA3WbwNpvOXenhyHZ9J8EzYaY2Qix1mXn/U3q1cSUQ9FWuZ38
	 L57sZqPZmrYpx5Edl/zzAg2rpfxj4JjlRC6D3Ssnmv1nIm2bCXLHW3Eibu0L2Sv/r8hJl
	 R7ij3zzEVlKYn4W23WSi6myiSq0vbYNL/VUF4kC0LZjrHT+wGeYc/+DDtNSdrqxltHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lS9Ls1J4;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43664606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 12:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43664606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lS9Ls1J4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798634638; x=1830170638;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=YaP40eGxlWmalwmXBipDxAnrIYA2y4afizJ/o8AQj4E=;
  b=lS9Ls1J4NhmWzAav4cO21cm+LI86jp+6rVMfpLr1qqRGRNeJbw8ft5Ay
   XTc01P5wETzXVp5U4G4Bk84V01oNxbEMNDEBsIyn3iz8ZacbroDDVzBmy
   0SVmGI46ZtCZ+7g/uRCr8QgeDAFBXvF6f3JFa/aXUPDgowizqMc2Jvgyt
   UPpI00OSyxwNbehYYWpcexGUuzgeuj0mjLSpRidzoLXqLAUqktYhw4rxG
   JjYxV0z11XEVNmsjS5ReULdhmm2UpNmNwXP0HwToDLJAM9RT8XVKrstJg
   6n5LJGAe1VL+7EvXDsbr9VN79HERWw8u5/ScL8xgyVmwFZ9nleVCt359z
   Q==;
X-CSE-ConnectionGUID: 0ss4cJBpTG+0CM6Yd8HAwQ==
X-CSE-MsgGUID: SgmcLQrWQ8S5H8PbRKrW9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7497413"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7497413"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:43:57 -0800
X-CSE-ConnectionGUID: AsRCkwxCTWWgCtFnyFHSxw==
X-CSE-MsgGUID: tyhvuUxSSQOBjhQUen/ZYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22333683"
Received: from abityuts-desk1.ger.corp.intel.com ([10.245.244.73])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:43:54 -0800
Date: Wed, 30 Dec 2026 14:43:34 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Jani Saarinen <jani.saarinen@intel.com>
cc: linux-sound@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
    Jaroslav Kysela <perex@perex.cz>, 
    Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
    intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH] ALSA: hda: intel: Release HSW/BDW display power when
 delayed probe fails
In-Reply-To: <20261229134228.1155669-1-jani.saarinen@intel.com>
Message-ID: <c8be4ac6-aecf-2607-a167-5a6edaf17b80@linux.intel.com>
References: <20261229134228.1155669-1-jani.saarinen@intel.com>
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

Hi,

On Tue, 29 Dec 2026, Jani Saarinen wrote:

> Commit fbaccb1b19c7 ("ALSA: hda: intel: Don't free card in the probe
> work") made azx_probe_work() only disconnect the card when the delayed
> probe fails, leaving the free to azx_remove(). Commit 49cc1269bfaf
> ("ALSA: hda: intel: Release i915 power also when delayed probe fails")

this commit id seems to be wrong, this patch is
0a5550dd94e61852941fb37142f4664ecddef312 in upstream.

> then restored releasing the display power on that path, but only when
> !hda->need_i915_power.
[...]
>  static int azx_probe_continue(struct azx *chip)
>  {
>  	struct hda_intel *hda = container_of(chip, struct hda_intel, chip);
> @@ -2458,6 +2486,8 @@ static int azx_probe_continue(struct azx *chip)
>  	if (err < 0) {
>  		if (hda->vga_switcheroo_registered)
>  			dev_warn(&pci->dev, "GPU sound probed, but not operational: please add a quirk to driver_denylist\n");
> +		if (hda->need_i915_power && HDA_CONTROLLER_IS_HSW(pci))
> +			azx_hsw_release_power_on_probe_error(chip);
>  		return err;
>  	}

Looks ok and test with i915 trybot seems to confirm this is working in 
an actual scenario.

This could in theory be extended to all "need_i915_power" targets, but 
would need separate testing on these targets, so I'm ok to handle 
separately.

Br, Kai
