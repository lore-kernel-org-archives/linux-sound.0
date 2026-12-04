Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383024;
	b=NhIzJQ1NLvm4+55FmnYwcC/W4aLc6vvOyrPRlpcC8eOhXQ4B9EHZQ3CPUdWoT/1SPUFd
	 B4NkUHTlXiJdSpBGmoVig+OI3XkJaGbVDVz+wP4IXD72tCtMy1hXV3s03YY8jyPYCtGjG
	 Hs5MZVP+IwJegufPv+iML9w5YtLMSiAsQt9oIc665kKVGPCo+78lPQ/g3lLIVdV//f7fG
	 OEa2/5kyZQ/5h7u2H8ddylka98qqfHpcKOtXC426WlgPBsM7VlVQBa58kJa4LcAkztrhf
	 fDspdlBnDq/z7styBpaTvmgcJzncreEcPK2EoZS3FJSK+4n/cQGXej49DzYLYbOaSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h6BIhrX64tSiRiiL/N5rdvhFqfzCj12PlN4Qkd123HE=;
	b=vr38z5QE3CprqaPJtIUSEWy5D8yr0GpWi/T2geoF5shflXWqf1r/HfE9hr7jF40qAuG8
	 P9t+GShaw89wpjJDYc5b7UPBlK6/clcVf703FDetbraLpOwimbglTZqmwHfb+AhptDbrQ
	 6Ci/YhqmogOqKtIy39LIOz+NomyuaXsphwMAHz5Te7q8yF2FX3lpLW9bLKEgwu0Ire042
	 C1UuTGnwc9GybGuxMs2kdo68xk38A7LrqUfC460b7Jm4nMw75ODC0TBt5sjanFlw0DOEK
	 toXZGP9uxbCZTfbDa7TrWbiTsCL+tFB9/cqxwHVUz2jNBP9q65UXapkXjR2nbxag+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+fvw4d9;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5F2606A333
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+fvw4d9
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8ddcf080ac9so441217b3a.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383023; x=1796987823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6BIhrX64tSiRiiL/N5rdvhFqfzCj12PlN4Qkd123HE=;
        b=c+fvw4d9iaUl+UaCkneuEtCnbfx6XrMDX6OXNnu0J1WmRp7D9PlxbdWrotn/KgOUK+
         cv028xKjitk2TNQlFwtDjv+ESdToH/lKGS339Rb9hzCSSngFs8Ghz6yIjvx3ue15+ic2
         xdi8BfIj8QHALWIrBgjF0rMCWOqJ8IGxsGufOstm1VbX3Qy8W7FY4S6+zwdavFP6Z1tj
         4vwx9O7O/zQINFI7ykKbzO3oxde1qRxwPxQLddu45BBL7FMYK9Tv0egGJj22h8BrNWA0
         nzRc997TudopoDadkFJXBaqBqx03+vPr06gTj2/J8L4SxZkKJtB2eIBLMozxoumE/Kao
         dKKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383023; x=1796987823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6BIhrX64tSiRiiL/N5rdvhFqfzCj12PlN4Qkd123HE=;
        b=d/JICsAgXx+fdTWuCkBK83HwafHD611/0k6EF4GqDtYLS0DuhpabZdT8YyiQBS77Ln
         RxtSMgPP0w4K5DVS5TthV3oINr68iP21quGuDXh91Dmu4WovJwJ2/VNBl/cLV7fF/u0N
         A5CV+KgPzjndcDJUsniLDuQMxCD3MGKwzPfD/QELJk+nPJhnJbon5eeZlm/nWZ5DN0N4
         nzRsOxozVLFhyjC4mU/Bq4NDpgheW082DJIaAFRvaIT+I4oJeljZv4M3kVx9+V5uv9wi
         FuivRX0h4beKEoHjKnAHvbCR8XNsSCLeRVc+pMs+00Wr/FFYufaqh2cfRVWkb7JX36d6
         3aig==
X-Forwarded-Encrypted: i=1; AL+hErEn5rmgTAPbBfaQ4CbjsOz4eBhu1G0UZZjwTNlTz//R24WKIald/H0dUgz6uPlZN0OzZ0nxXvD4BufDvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8yT81xGu9sXmKxNsQD4mY3a0eB7ShWdRJyuLBy/vkwu8GFz2xk
	Cf4O/rTgLqIahxNKBL81kQ219pO6UtTU8G7q0tAR54oSXVrCbJiOySgN
X-Gm-Gg: AZFdTZdNz59AieX4TzMhZfosZFzCjaoCQ7nxpz1fWFlmd6WEUpIAvNRZFgdI4uR+hc7
	ZBPeLsLBhO7qN6zbvaFnarCJUrLdKIaLXOXv9xKU9zrwnu45dAvuVtVCuAloITlWPgrEhZUGCFl
	11fnRmHfnO6p5KNS8TEteJdF0T7XwrjTNycEcslhIUyS7ahLNtmPV0L4e5aClSxUDYuVIxH3hPX
	qAQDjIdK4NaXhyDaYixSHDhHroKhlou/dPojT0rH+Bi9stqgIyZWGxESphTHsR0FNFMBl4X4ND6
	YCa/tqc6EJcQZLjhutZuE43reghSPbCEckBBDXQxjkcvBA/GjznWNLwgIy0wkQuVthi+ARaT42o
	GxVUKUKoXjWvQ3aNNShYO4Q9q1/FdHb21urfcH8O9v0eMuwvCI4t1Z/lqu1vOR82/TNKi8dPxLk
	7VEBzKxpMsNhNMC+5y9FB/3mmWQM8wJ7qdfkJzV8jAyf9GfQa5FSM01mCmGGiIffDtn1yxpFyz2
	hUuCJ/4U7KShLU85rB4wU89mbmhVR1XJINBfD/9u6HbmMxpMd9pj+4BuPPdA8Rhx+ZvLN20uJnO
	+lzmixU+4IaH6HTdI9zLBiqcLpi2kQhnmT/MXVpWlb43ZuVSjdlIkM+g4vqkEzOQ1nFTLOuUBLO
	LGX+psZOLmCff/+qX63Vg2m9fjFIanyMH2RPxsagVDexl
X-Received: by 2002:a05:6a00:909b:b0:8a0:70ff:ab2c with SMTP id d2e1a72fcca58-8de2e8c17aamr1680584b3a.57.1796383023081;
        Fri, 04 Dec 2026 03:17:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:02 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/9] ASoC: amd: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:35 +0700
Message-ID: <20261204111644.63432-1-phucduc.bui@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/

Changes in v2:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (9):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 +++++----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 37 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 ++++++++--------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 34 ++++++++++--------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
 6 files changed, 61 insertions(+), 102 deletions(-)

-- 
2.43.0

