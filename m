Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048651;
	b=p9uCIlHjZWZQ0TRJ1ITQDDux3Xf1cfc+mphiCIJNW4Ki2nuLOSl79WYIJLSuJhdI5Z9/
	 cZZgQBM1xYLjWG2j6E/VfQkikUbre5AOgQXk4inl8IEiSqHZ2zn/gDiJjHvlij8KjdIO6
	 7w4gR1GoyqePlUxlHbejsCrmsdPCD/RSCWyyPM7KE+C7OCwN3OnYRsBfuZ4+kJ/sRfk6D
	 KergHFEwPFwoVDJzxShcXN1JltlbFx+kaHtCoFZpi59CGgKMndauY+GMUN8u4OFt2uCZH
	 CMTJVa14437gxp2TlioRn9XAz3k9Kkba3hOf5AmCg7Vo2xPFl4H65a8rHdvUFCuFEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048651;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b5kJrgIGMTTVwwZ2Qh2SU5fNtT4UWs588wCJiTA0JRQ=;
	b=wVgc9GGX/BKFd9lP9fYsrP6nCcPPd67D5R/JpPU6tVgo3q6D984NAiIaH/Y9/tAdf9o+
	 5JG2a7pGf1kqH9VDyhecQAzKQli4oezrzl9vnXAs9i7mxY+cT2c08O0HLBzvekfJCislo
	 bwDTJv2fv6HFX087Vpsbm3tCKB9uzv/QeASeUTPN+4MCkRIuMNwlXyIVTfrzSbTRPpmU8
	 iSFUII03fnH9OSTog+kekLKifPqi4ghJifT0cVIrq5C4JZ7q5Wxpczm+k5I2/HZ20Cm5d
	 XslQqpTTodoU4mHTW9nDYWk6TDcEg99qPEPkGOgmrGGEhF3YDaiIB9gV/5XmTkyRS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6QFzT+z;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794DE606A327;
	Mon, 30 Nov 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794DE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6QFzT+z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048650; x=1827584650;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=b5kJrgIGMTTVwwZ2Qh2SU5fNtT4UWs588wCJiTA0JRQ=;
  b=l6QFzT+zIetF/JJNY011Agmceqy5ODJs55NtzULmSd9qnaYten1Bpr44
   F3EQ9djYgKd820UlKhZ34VC7Z7chYi6H53pDaC4W8LgZgTkCdJylL1FK7
   6tr7DXZaAO3iCz8mCRJdboLgiaXTS3OIaHUvPYyDQuYtJivJVBEj4kL0W
   kl3UcEniursTngDLxDXnmmI1FTidePWXQW47344UUeT3k7hClJGNoQDV7
   TKkfj25UbDWDOXePvtw2g0j+4iz1AY3pyVBadq+41xx5S+cYz9Imiw4yF
   KkTMQjdQm4RVoEn0sqiMygcQB74c0NLxOpAV900r0iPyAyqAeYYWlrsml
   Q==;
X-CSE-ConnectionGUID: Vs6yVxfqRZ+d/mdg0bCrYQ==
X-CSE-MsgGUID: 2LV+hDxESxqcvPZXBhN3HA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4769169"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4769169"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:24:10 -0800
X-CSE-ConnectionGUID: 1EKmnDDDQ2qkITvDppBFlA==
X-CSE-MsgGUID: uF68sGieSEiZsleTFZikFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12943668"
Received: from amilburn-desk.amilburn-desk (HELO kvehmane-desk1.ger.corp.intel.com) ([10.245.244.87])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:24:05 -0800
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: kai.vehmanen@linux.intel.com,
	Jani Nikula <jani.nikula@linux.intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Tom=C3=A1=C5=A1=20Hnyk?= <tomashnyk@gmail.com>,
	Wim Taymans <wtaymans@redhat.com>,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm: Populate ELD Port_ID to identify audio endpoints
Date: Mon, 30 Nov 2026 16:23:50 +0200
Message-ID: <20261130142352.635531-1-kai.vehmanen@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ELD Port_ID field (bytes 8..15 of the baseline block) is typically
zero on Linux today: drm_edid_to_eld() leaves it empty and no in-tree driver
fills it in. amdgpu, radeon and nouveau pass the raw connector->eld to
the audio component. On the amdgpu DC Azalia register path the value
is a hardcoded constant, the same for every port.
Only closed display drivers fill the value.

Pipewire added support for "Port_ID" in merge request:
https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3025

As a result, when two identical monitors are connected their ELDs are
byte-identical, and userspace (e.g. PipeWire/WirePlumber) cannot
passively tell which HDMI/DP PCM belongs to which DRM connector.

This series adds a DRM helper that fills Port_ID with a common layout,
and uses it in i915:

  bits 63:48 - PCI domain of the DRM device
  bits 47:32 - PCI bus/device/function of the DRM device
  bits 31:0  - DRM connector object ID

The upper half follows the layout documented for the AMD Azalia sink
info registers (dce_audio.c: "PORT_ID1 = 16bit BDF"). The aim is for
this to become a convention other drivers can opt into. For drivers
that copy connector->eld to the audio component (amdgpu DM, radeon,
nouveau), adopting it would be a one-line change. Comments from the
AMD and nouveau folks on whether the layout works for them are very
welcome.

An alternative would be to fill Port_ID directly in drm_edid_to_eld(),
so every driver gets it without changes. I went with an opt-in helper
to avoid changing the ELD contents seen by all drivers and existing
userspace at once.

The value is exposed to userspace via the ALSA ELD control and
/proc/asound/cardX/eld#Y.

Changes in V2:
- rebased on top of latest drm-misc-next
- added reviewed/acked-by received so far

Kai Vehmanen (2):
  drm/eld: Add drm_eld_set_port_id() helper
  drm/i915/audio: Populate ELD Port_ID

 drivers/gpu/drm/drm_eld.c                  | 42 ++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_audio.c |  2 ++
 include/drm/drm_eld.h                      |  3 ++
 3 files changed, 47 insertions(+)


base-commit: 4991c2c80fb984b50c3b405bc4f4472d21dee049
-- 
2.43.0

