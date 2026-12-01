Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130747;
	b=DMY/dZ6Z7LpBHbwIJ3DnnazTjXUNvGBCAWHs7xGxi61oHptyxpkKoOR9U62DFbzq9dN0
	 B7mY5AmxSDx4EQfGHCxqamQMVo7piZEXT1Uje+gd3wg57R5p6wCBTezukvoxMIfhYRT6F
	 +y98uk0lb3nhV8IeWMFqY/qi1uAcypctW+QOE1OJzOUDk0RWcRDZ3WAhcaE3vEw5YhwvI
	 eSfFdV09qWgDvxGVda9UFtwPyzbJyk7lYzWFiB6vtrV7jhLGBPSo/qaTn/X5d3DjDSOsu
	 NpHBf70YB9+5W2QjzwtH09m6vdC7clvTTX/u2Te6rKaDPTC5BMJjkE2bkZGpTPKXT2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
	b=oYDTjlW6UTa4B4CXj9ogS8sXgAkVu9ZJCl9ym6ZD8lpkkK+9Iyj0vzT7Y80qWJV39g98
	 NzzxPcUmbsibrw0Yr5LCZ/E+dsWYDBccmHic9/GpCwm/BERc53aDADRmEpcscxqvVR8EI
	 sodDCPDG7b/LVNiADuZnGD9LLuUV3I5n21mOYQURSbsZwVtY4qqmQyO4UqO/lZIolqNi6
	 D9rB5DOxdxM5Al1eEobqUpmE8Ko5l24fdYMSrsQCIq46M/egqeR1JvqO4I97eMUdF+0ym
	 N1JXIZ8R2ckI195bEY1RjgG5abJwjwjlB4IS3L9zCyoRMmseLZz2PNhJ1S2N5FmM7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B122606A33B
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B122606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1738844f8f.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130745; x=1796735545; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=FqoPgt0ZTcDKXp3UMNmApu9O9Sv26NCUCOTBGTkO4eNqGds/7jU37vPp858Nxl0OoB
         mCs682dzhpu1zkJs6uwRFOVAkHBs/Po/5X80L0WzNB+sx3DVYEjo7fR23I8SyiVr4e5P
         ppfjZuOlH3XZTK8QaUM1o9v/u9GB+6lcijmQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130745; x=1796735545;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=h+Z+aznY7uQaI9l02KPWQSFBMN8bMhXcCkkeFdOAQxbBF33AQxr3Xzeao8uW/1ob3x
         IuGmyqGxANVg06DDwRSZeuzrBhv4H99zp62n68P1bLPESDbyg6WLeSis9+aZfH8rwN55
         tA5o69wzoHeK6JnfJ7VjFfpO3hpgGOlKZzENJnpb+sgy1XQNPEJLBDdvmMLGrBGBNuKm
         z5FxUZ31ooMX1LAk838WcaFoO5XZ8R4aU/ZbFsjVQmRgV3G3gz40Q889TyWzjyOdV1+k
         0q3+F1Mxvc6Ec7lEMZ3Xnd76aWy8f0uMuKu2Ihb7qkfuYVpEWRujAc9kxaUoVWPjkfm6
         2epw==
X-Gm-Message-State: APuU4Z+DdqVBDYQZsj9GZlpM+2ltRI0kqp9U3UvX13KobNDPCkM5Hql7
	oR4qyNWwbj2GHDWG/lfCAFfrjrvulD6693EHNYmAP1hJBr4UdWqAvnZGwYMm0tFlvCskD6ED/kG
	2/H9Y0z6POPcG6swpNQE/q81hBtr/zKJEWGrsIYCrJEXS5h5goY9vS3a+NQ==
X-Gm-Gg: AZFdTZehQZWxVivP5yZ1p97kZ6Drmj11leNdhv7vM0O038fqF5YtIiMU7UV1aKJ3cv2
	MODOvk/o9Qn2DbwVJ7qKdXHu0pjlSesR7BY1Vc/w0XAw3gYhFwXRJhEA9APsiE0DzTSXdk8kgpZ
	0RhBq6vdGlTrUN4eU7Vj+cZA02ws28Imn3nXKoBLyP0/EWW3MM9t9e1BP93+X6IqvkJ+ez4yGFZ
	74WTlDhkkJWaE34t7rAgNkB4VB/qGBB5Epzk+hTR6wMWaJW8MSQPQ3eNe1VKz9muEXxbYgqASyn
	HhFDXV/j0Q+gHtyFA4CCwEERVRH1YcO0OXPvDeC57jvQbg1IWhhTV6eoJj3mhpxrGKX/wuDTMWW
	dFqU/Onoq3CkmZ//9WX3ri56YSyNjoBENwLSyBA79JNOQpCvjBTjqOjCEu/MuonqdmDJDAdEmGE
	wm923tGLFTytcxhs2fGyJarpnwM6tEXUJiaX4ra4oEJoqWa7wOr2W8ZqVOKubf7xL+T7Bu/iXzw
	S+QsjCeGKILLT0Klhy/ljijAloY+Gl/UxFbrZH+gfIVmclI9fRYv4cwO/5OCCkga9Zz5CgdQItw
	Dun5D5xls0rozl99zfsPqDboK26w1MnO94IW58H8jL0T7O4WxO/k0n2dKYoG0w==
X-Received: by 2002:adf:e014:0:10b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4abb400bb42mr53075997f8f.17.1796130745367;
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/6] ASoC: codecs: pm4125: add compander channels to the RX channel table
Date: Tue,  1 Dec 2026 14:12:05 +0100
Message-ID: <20261201131212.161224-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The HPHL_COMP and HPHR_COMP switches pass PM4125_COMP_L and
PM4125_COMP_R as channel index to pm4125_connect_port(), but
pm4125_sdw_rx_ch_info[] only has entries for PM4125_HPH_L and
PM4125_HPH_R. The lookup reads past the end of the table and the port
number it returns is used, minus one, to index sdw_priv->port_config[].
That writes outside the array, onto the fields around it, including
the sruntime pointer just before it.

On the Arduino UNO Q this crashes in two ways: when alsactl restores
the compander switches at boot,

  Unable to handle kernel write to read-only memory at virtual address ffff0000c7e3a0e0
  pc : pm4125_connect_port.isra.0+0x2c/0x78 [snd_soc_pm4125]
  lr : pm4125_set_compander+0x84/0xa0 [snd_soc_pm4125]

and on the next hw_free after a compander switch changed the stream
pointer:

  Unable to handle kernel paging request at virtual address ffffffffffffffe0
  pc : sdw_slave_port_free+0x48/0x110 [soundwire_bus]
  lr : sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
  Call trace:
   sdw_slave_port_free+0x48/0x110 [soundwire_bus] (P)
   sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
   pm4125_codec_free+0x2c/0x40 [snd_soc_pm4125]
   snd_soc_dai_hw_free+0x54/0x68 [snd_soc_core]

The driver already defines PM4125_COMP_PORT. Add the two compander
channels on it to the RX table, as wcd937x does.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/codecs/pm4125-sdw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/pm4125-sdw.c b/sound/soc/codecs/pm4125-sdw.c
index c279bf0a88b1..06d51b185e6a 100644
--- a/sound/soc/codecs/pm4125-sdw.c
+++ b/sound/soc/codecs/pm4125-sdw.c
@@ -23,6 +23,8 @@
 static struct wcd_sdw_ch_info pm4125_sdw_rx_ch_info[] = {
 	WCD_SDW_CH(PM4125_HPH_L, PM4125_HPH_PORT, BIT(0)),
 	WCD_SDW_CH(PM4125_HPH_R, PM4125_HPH_PORT, BIT(1)),
+	WCD_SDW_CH(PM4125_COMP_L, PM4125_COMP_PORT, BIT(0)),
+	WCD_SDW_CH(PM4125_COMP_R, PM4125_COMP_PORT, BIT(1)),
 };
 
 static struct wcd_sdw_ch_info pm4125_sdw_tx_ch_info[] = {
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
