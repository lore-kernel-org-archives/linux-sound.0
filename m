Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728653;
	b=AQ9Tye336ulgZilnhXr0Ns5xqqHxqqqN47EB7LQHeRhwMdMVCtJKJa6zbtNIL1vYsAmj
	 nU+UYFf0b8htIcQdTOn4X5R2CJjnKq447j5+npjsW4RES2BoPzBuMORwO9GYSo65GpDMh
	 xmGve6cp2TGDUzah44cdS3d+JNEM82gDfc5SttDZ/QfiJwnp1SL+nwKdZvDcQt12PL6X1
	 6k31M2tP2fdNdRtN/bTehwxdP9rK1zhVci4IRTaqmVAsTafYdf7NPbqtQn+RVn+VfeEzA
	 0x6iprF8oiOn9+qSxRyFHbIgiPGieiogJ/9ntZynXgBAGgv8pnJLdUlaPf3VIypvYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
	b=lS9kuaezRsfxkIH1aPK1nILV4EYHpMaP+fSzTwuTJkd/Xbnscu7/aopGcwb8rbkCa9pT
	 ZmYXJuemPmClsXnx60gtuG+uXeM1Acin8R1d4Qp0chufboB9CqIaqbg4XYYtUazM89SX/
	 QQQMHy16fZafjCc9xLWW+la6oM/XUtt0Tu5RxMTMSkhZaz83o1DrESPOMgXxTnhOsZ+eR
	 cbIcW1NUOsVWqDPq6a6EG7ZszxkDs/s7IVtwFclJ7S4+R++zOYXIWUxRgB13xydC+Xijt
	 3Ks/3R6XnJEKENsJqY8dMQKiCH+TDnTQqJhS5NIFVYsVWDzfc4QWW3ZhJJo+q5LkPbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syjd6aSl;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C89606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syjd6aSl
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2811134b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728653; x=1797333453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
        b=Syjd6aSlmE//NDzOzW4aRP84OK7wLbncGuNlx0GUBenv8yy+EqG6BAa2mXhSw63SDl
         ejDRcV7JixPvrTXDWawGuo5ABRdhHArj7UuGdlVxaWUOP1F4E3w1oTo2+mi4f8bfNLac
         GHolqOBpX+FGwVTDkvGjauQtqAX7gBnEMimlYi9IlxJEgElK+w5YeZt9rkExd9vG/tia
         zMLUt/qlwG6EVpkKG3RJ4POONkugbkRRLbcNkMTRSetmLl47Z5NLFl/ZybvrFFwMo89U
         jsB7N1i6JG/4LzJ2n8zR4eE/zEBjy0Orpru8951lvw3cATg1VexPf2u/pUHDqX2kLjAq
         IGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728653; x=1797333453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVV0kcyMMGFMcNg6BGP6Hj1fwg74l4ASwFf4dHeA+EM=;
        b=pHJ8YjvGzChc5YLjzK9TfzOmFjrR37T2i2R1tI5TEz9UPnsNT18sVt6N4bvhwmRo/W
         +WXPaXiRIEetQbzXaeEiaPshaxE2hYg796k8x/CRHrxFtbKJ0d10e65K/zBVC8c/yKDY
         wsTwBPkC+6745vpo076iVOvB7hHlca8zspCYB1epnARANiVvS2vPNo+VPX1eR9382Qgk
         paZ4AjP3VjtOJHIpi8/MpzQ60WspBHFGCtsku//34Gi8Xf2wRVolcJCTwvnd3dPEx+Ed
         UdSMY9YDMO5zR62W6keIph2QBu/cuZMwuZNy2/5hW+JebIVVdHeAadrXGs0eooXULnye
         1Qkw==
X-Forwarded-Encrypted: i=1; AL+hErFjDis8ngIfNsU92fNkC++kVkvu6jya6sqHYMt8QkWvdwHBCsfrqklRVecucbEA+nPfANrY6+3xG3o8rQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89YNYaHFV933m/4H/hgLeQkyiPbeFHm3j7twE0hk8RhUbUABXI
	WxliJ52g3Swa/zq/KJXYNuiAX6VLzRqud/0o4I0jpjLGEm1taHnvw8nj
X-Gm-Gg: AZFdTZdjHyh3duRIyYNH8nC719UZgv3E998K2xDqHsP6QfA1MN40WWHkogyj4++gIQF
	ErknHwwkVr5Usm/lOdiEZsaV/ly2dSXV29wCFynlTsEmghYW+mUDFl0ZGO3OtHY6t89q0BaDNAH
	/o2yY0UzFSsaH4IAmE9M5zoumD5O92A1J7AgZHXrtvTz3b2ux3qKZ54qaUAHK0ML30F6cMusugb
	9QZQsB6M4fsiGLY1ATDmOoWMCefTzFNWW4KyUoa2fx65Q3HUVo0efsKnRCljfE0V+JSTaBe/Q3n
	qu3N93H8QV00TGIiCrbmzzt4as1KWczf1ILpk0167wPewta7XNbplQOx0mr3Glp7ihReeXjx0r0
	XF97KBzL6iL+hcJAioOiFz0CALl1hCxoK7Ph70tYZZROcy5qUU2Sl7g4lXG0y4Kio8QqTuSJJvR
	EdrQvRwXZd3Hk09z97VJc/SwoVa2AMBVuztCYvNwahREMUfYFgLU4h6Po8S5J+cQMBUFcxdr8O1
	krFJJCx46CnLG5W31aGuMAf3FsgAeMGd2cAXz09IXUgyle1c09YYkLOTvMYcnPvf8WqNYq2Rdjj
	zFow1XVmSWA/2c5CCeHut+uSvH5q/upjZfKvYE7VonthAldQfEjMOs6GoIuqK0UxsMuf+vpOPe6
	z4i9T9mGpRSwZ4Ghb6KEg5+2EpmGbSJC22iAUwK5e+sCVBB8PPNQYuSXH+mJZDw==
X-Received: by 2002:a05:6a00:448a:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8de2dd004f5mr13126615b3a.36.1796728652670;
        Tue, 08 Dec 2026 03:17:32 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:32 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] ASoC: Intel: Disable jack detection on exit in BYT/CHT boards
Date: Tue,  8 Dec 2026 19:17:13 +0800
Message-ID: <20261208111717.1433-1-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

From: Suyuan Wang <stevewong@hust.edu.cn>

These machine drivers enable jack detection with
snd_soc_component_set_jack() in their dai_link init callback, but never
clear the jack on teardown. bytcht_es8316, bytcr_rt5640 and
bytcr_rt5651 only clear it on suspend. The ASoC core did this for them
until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the codec can keep
reporting jack events to a jack that was freed with the card.

Add the missing set_jack(NULL) calls to the exit callbacks, as the avs
board drivers already do. Hans found the first three while reviewing the
same fix for bytcr_wm5102:
https://lore.kernel.org/all/04a48b59-07e3-41e5-8070-71b5e3f12acb@kernel.org/
bytcr_rt5651 has the same problem, so 4/4 fixes it too.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Suyuan Wang (4):
  ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
  ASoC: Intel: bytcht_es8316: Disable jack detection on exit
  ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
  ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

 sound/soc/intel/boards/bytcht_cx2072x.c |  8 ++++++++
 sound/soc/intel/boards/bytcht_es8316.c  |  2 ++
 sound/soc/intel/boards/bytcr_rt5640.c   |  4 ++++
 sound/soc/intel/boards/bytcr_rt5651.c   | 10 ++++++++++
 4 files changed, 24 insertions(+)

-- 
2.55.0.windows.5

