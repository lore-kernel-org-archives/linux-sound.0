Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523584;
	b=OSFKstbn3ZEcOILPCpBKzDJMraFPqvoSzqDWhKJ/tlMQRgCzU/QtakQh3kFEN//w7IzV
	 c/9mX50jby8MGMChI2Yi9Y2SOv90DvHKmLsgXiSHXioI8vk80tdNASL6Fj688tjniodNM
	 js38LxE8l264NBsc6mJN7ncy/ysjd8m1Y8UoPO/MHqocpZuVgC0+YKkMccmhXh7qfcm9u
	 dqoKZIURfsviPVlmH5mdyfytw2R07HRWO8MSaGe35eSe+0L/X8G8UPFR7jhwaAebVrkKR
	 NHCfXeV5DQsgzvKfhhfdxuADzSOHJvuQNRpIX+NSpEoL/WFkkAXNrEAL4JKDQHHHiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Organization:MIME-Version:
	 Content-Type;
	bh=tRefZjX/z/JjYD371hUi+LPspg/QhWxkKw0UaMxAgts=;
	b=z4QdmcXIx5n9gWPFBpwKfFnqIGrnD+/1ypGf8PyiSxpad19DcZsKkH6J8qDgXJg5AtO8
	 sU+a4Fu0HhhdMhyEmCcfOW59stf1ChZmQg275XY9HKjMMNEegjbZ8zOJHeANY/90HHN4+
	 3XCHYciifYhaMmPV0E5/HjUyu0dwM8p6gNbDprxPhLVCkaJiaI0FESaE5n5QnkWUjyhgg
	 c4N6ZES8NYAWlbDdxBs8Y/cAWDuPDS3ewmQaU1pBzLv7gBh4B8oqWjOJrW2816BOW2r0l
	 0juTzo1tA5R6+zJ6JsFP39USihe/BRlqVgPNo22PTPmaC+7bmzeVyF7gKOXAxpr087Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdtyVJpM;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E33606C245;
	Thu, 17 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E33606C245
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdtyVJpM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797523584; x=1829059584;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=smXshlyKjJ02PF1Ct76Wfcx4JyY87J+f+nloYqfuLy4=;
  b=SdtyVJpMMPDni1uE7nKiTUVwkkCr4ICHaGSbBVDipdWUNqup3xmNzdr1
   V0G5maoUY9lbAWARw6hEeHBTg/i2bh7nAaZ4or8E69pCA6HeXd704ZYqa
   jhdQiCES4iZUfQI+KFW+zRHDcwb5xfhKzfpBEWmGalasnvJzI0vhmbtqL
   TFQzkKc/6EVNo1DICYKD2ENvJl92TIUO1B1n2ISU/QM8EBwXIeXTPMFX0
   hPfFfo8bKFYGK44+RNHKGMywTFsagmUd5sngZGcLk08rF6ctD0MObTDOK
   IjYp0t0CT1TaRB1s3TtEjhKr4PuQ9Ds7i7L/7QXBY8Bkse5hcGYQlb358
   w==;
X-CSE-ConnectionGUID: X8rdZgSrRjipB4cYvxPt2A==
X-CSE-MsgGUID: hW079Z00TKqTNCK0sgfDyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="172347"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="172347"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:06:23 -0800
X-CSE-ConnectionGUID: 1NLURH2mTJOSqnUctbG6gA==
X-CSE-MsgGUID: E+Bd2q0WSpaN0kuVcFwI5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17889228"
Received: from ettammin-mobl3.ger.corp.intel.com ([10.245.245.231])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:06:17 -0800
Date: Thu, 17 Dec 2026 18:03:31 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
    Maxime Ripard <mripard@kernel.org>, 
    Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
    Jani Nikula <jani.nikula@linux.intel.com>, 
    =?ISO-8859-15?Q?Ville_Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>, 
    Rodrigo Vivi <rodrigo.vivi@intel.com>, 
    Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
    Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>, 
    Simona Vetter <simona@ffwll.ch>, Takashi Iwai <tiwai@suse.com>, 
    Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, 
    Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
    Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
    Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
    =?ISO-8859-15?Q?Tom=E1=A8_Hnyk?= <tomashnyk@gmail.com>, 
    Wim Taymans <wtaymans@redhat.com>, nouveau@lists.freedesktop.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] drm: Populate ELD Port_ID to identify audio
 endpoints
In-Reply-To: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
Message-ID: <289a66c1-af26-a8ba-b826-703da36c30ce@linux.intel.com>
References: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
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

On Mon, 30 Nov 2026, Kai Vehmanen wrote:

> The ELD Port_ID field (bytes 8..15 of the baseline block) is typically
> zero on Linux today: drm_edid_to_eld() leaves it empty and no in-tree driver
> fills it in. amdgpu, radeon and nouveau pass the raw connector->eld to
> the audio component. On the amdgpu DC Azalia register path the value
> is a hardcoded constant, the same for every port.
> Only closed display drivers fill the value.
[...]
> so every driver gets it without changes. I went with an opt-in helper
> to avoid changing the ELD contents seen by all drivers and existing
> userspace at once.
[...]
> Pipewire added support for "Port_ID" in merge request:
> https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3025

a friendly ping on this series. Patches 1-2 have reviews from 
sound and xe/i915 maintainers. No comments from other GPU drivers.

Is the common bit ok for drm-misc?

To clarify the merge path: would drm-misc maintainers be okay with acking 
patch 1 so the whole series can go through drm-intel-next (or should I 
split patch 1 out for drm-misc-next)?

Br, Kai
