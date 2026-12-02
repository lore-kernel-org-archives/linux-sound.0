Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195099;
	b=LofOSmBEUKyZlWRdiWjXvG6/faXSpLM6NkbX1buSEgvvL2QK5h0XPW8fZqplmSkoy5BR
	 YdeHydURTRyS2IZ5mNkphTqUF3XI81H84z98oopqvL8fVTh5poZk7TyG1trOXB+e/AeBY
	 C+5p8YgEJnMx/K3AiS4IYVEKpFFQ314u4s9OcNJ7V5S4OCkzJyMPP81OBB0dJXusEQn+W
	 eKATshEiMPFfFIA1CBzFmQxVVsne+lnQEHeaETDq0g54Ua5mkHq7EQpKwrZkYk+1DLtMr
	 FGu0kU514Sk3MYfDByKFWNIAAsxA/0ICeCi9UWQimWfpNWXDeCnYxY4HfrGjFD00t8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
	b=DztmXe/V/IRauNkn2muAUoEbY91a0RCrbsrWbNMYCrpx8b8aS5oJB98dMnDTbToHqjcC
	 /ap6V6DPTJqy/w5Jv1rGopYYg0UKXq7qhYSeqblnh6csODS87hulDPO3VWDRo8667PQnu
	 ZoU6RNX28xOJH8rXIsoMc83olbVvGGrr77TCsESa9tcCE2U2fpoONgtem0lM3swjCw5NH
	 d5lqA+/R/nC8LmcfzojdqozpxwAj8J8MPc2netz8U+uYBTanz33ZE3ejA1IubngC+A9NU
	 CT1gue5xH4MnebLvPmSsztYfZYOynhBtq5UYb/XsLugeg+CXXIeMKwDC9onWZt/CIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grdXV7iO;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3433606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3433606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grdXV7iO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so19585928c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195098; x=1796799898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
        b=grdXV7iOf8thddbBMefV+lxaQ5ywZ+WtkjsKVgUBClVOxJCXsR+GWECm68BOGDl+6N
         KQp1qznJ8mfyX0f1hvpZfxjb4kXC0J/r1IwCOHx0+LNtgq5yPaBtuvhICGkLDQWSIvq3
         NpM3L5E0WcTyU6BqqXYYX+B7lmCt9VzGQazNLDU95EcxVkx8QamKXBjwguSoIOHBWwWv
         zallLo8vUvql+R6/29wYe/nc5cOHRPFherHN2Xf7rj9YyQ7uHKmidvpTiqF4moqd0Guk
         Pj95RVcdLgOLE6HrEamT6d03xanb8XOH+2sryYwfVXmA6j1+nSTF7/nChEm9ZAK/mASq
         mOZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195098; x=1796799898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
        b=eMEj7HHlgIuewfoABOED/HQHRM0jy8OqMx1sUz2HVD8Ex8Dg6oDsNUa8uGbmKajXss
         qSpnGk0ZanPWUT1EJew7KUjkC5wvyWvv1jJuePgPPWlqB7ick2E1kpK1bZCv6/QoThcE
         FsDTAWbizazu2Vw529JtjfQn5joPkjCeY+QCdDCVxg5vLpzcCMw0d6Qc8tMKt9ntYoip
         uI3ZsUCqprVZfxzt0YCuTTYDL7JvI/TkEWjOSZAtSa8OZhM0nWkNhINJ2aGpq0kDH9JT
         ln3yf0gF5blcXVhua+sDjlwslkzbpWPcS34qTBsdzcZRXs3yOfyWCeaCtRIpsO00HNBv
         SGmA==
X-Forwarded-Encrypted: i=1; AL+hErFauaY1VhHzRRpwzUH/DoXgKMJn6+S8wgWWS8dwofxwOOV7vrpDH/XtyJ3RnC32h34JUYm/zSSaxYA4CQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qcPRSzkVflzYATkTKicdAnlwehldO7HtmLtr4zKMdOf/HZxBW
	YXW2pfiRFbEhfbfzIyAf3Fse3X0R7HbL3GZjMbgwCDNYk67ucRS5Ac3H
X-Gm-Gg: AZFdTZc8rUpmnus8UzscMXqjlTVY2gLBNvC3HIvPCxkTpyUPOb08bmZ/R/bWBvxN0z0
	vz9xfYxdCyGCDJNPL94E3jWBKYZDsgo56roIUnUE8luUt5AyoiympkBuP2fpWOMSFxV9NfccKS9
	TZgEzmJ/Li/9eHYK+B9GMyoyN/Y86Jj7xD0lKSGnz9GvXj8VYr7aRdcb7DUuqA8Ls8wDR9xLDcJ
	Iqa7HBQMgvU5iTWFoOHUaedDFIsu+jWOMbfZulEnRZK22ZR3m68dTguFN9uJXE+q+S53NjUpQ/m
	Ev+tORIQS1aV1wnhYoMJSFk9t8L8P4AqIglAfFatVfpWqxNDU2cOrHofcMSopL4rZFYGS6pYAzX
	/1HeknCvbGVuLpXkgo32yCEcOKvMKp5izb0+egH4L81+flx6XhozhdocjpcEl4qG6sMASCsZiTF
	xNEU691RmeG6QEQ3jHd23GOLLXWWMmjeVVQ5JWvSh+s4+82R/0EclqMgddGHjYBo1YeczpDC4dp
	jbaNP+ySHpdj8TeR3A99e9N7Qqh+Eym1bM3/OQFHoM010LpvVqqc1BKGLuyxDC1mISZLpFPfu47
	88s62UKerTWDSse9xQg28U4KVhQAPr2WbFRZmgTOxuaw0P6aNS/GeXk=
X-Received: by 2002:a05:7023:a5b:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1b5568b9f5dmr35158928c88.28.1796195097683;
        Tue, 01 Dec 2026 23:04:57 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:04:57 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/4] ALSA: bebob/oxfw: bound AV/C response walks to the response length
Date: Wed,  2 Dec 2026 15:04:48 +0800
Message-Id: <20261202070452.732525-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v3:
- Patch 3 checks the entries at discovery, as Takashi Sakamoto
  suggested. It no longer checks the cached formats or stores their
  lengths.
- Patch 4 is new and checks the response that
  snd_oxfw_stream_get_current_formation() reads.
- Patches 1 and 2 are unchanged.

Changes in v2:
- Patch 3 checks the length in snd_oxfw_stream_parse_format() instead of
  a new function, as Takashi Sakamoto suggested. The stored formats keep
  their length for the later calls.
- Patches 1 and 2 are unchanged.

v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

Maoyi Xie (4):
  ALSA: bebob: bound the channel position walk to the response length
  ALSA: bebob: bound the stream format entries to the response length
  ALSA: oxfw: bound the stream format entries to the response length
  ALSA: oxfw: bound the current format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 15 +++++++++++++--
 sound/firewire/oxfw/oxfw-stream.c    | 16 +++++++++++++++-
 4 files changed, 32 insertions(+), 6 deletions(-)

-- 
2.34.1

