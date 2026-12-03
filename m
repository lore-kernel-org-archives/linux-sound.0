Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317759;
	b=lQNDLkIqsLoyO9k1TXN5e09SwFngGG9hoZTKVZ4e+tWczRSB9SDTs6bUo0HqgjWJ73jT
	 Nti3cvt3obrbfrqtJD8BR7YdowMfCoa/TNFUWKBTvY4lN5oPaYGzuxeD3FLF9afQDT5Z/
	 BWx2kUzpYknt4t8iGJwNQBfelpNcu4uBQUoGLHZRc9KQYS6IvfanwmwyXrN/RIg9o2mG2
	 ++pacs6HOb7rl8stIrrbiWMFIospj5cn/+8MwC+N4LBTFtKYmTRpEwPaYsrSC8ydpda4A
	 diL8u2hTTuqZ3yAJ7n7DJW0jvidlNXQG+Msx2MlD2s4Inlb5d2vRW0E2prmHLu7VsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
	b=W+cfH4+/vCZWYdYQVcyfNwbT0nAOCNWR+YUduW4CSjrFk5HnYkErcnG9pEyTpzvV/cdL
	 XTdvq+6UnE+fD77KIF91qr/gsu1CLiipiwVjb7FsU3eHZR4ndkkDWEHU9pLFcO/mX3wmU
	 MwkxHLskQ139hc/ZEQiwasO23e9Epwv04QbjBXPTHlt5DnJk5oMTtvSLaDAaqSyTyZhvP
	 YCdhhWLfAhUeoELViw4NuNjy32C2nqniZFdCpumSit93IF6j2+OWQETxsL0Tu/l1vOsoV
	 Higsyy2FgA+39i89iHMxGh0QL7UNgdtn7pyANtsNo34OXvWyNNNlg3o8URS/GR4AFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wo/r6MDw";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C42F606A32F
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 17:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C42F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo/r6MDw
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-18818daa3e7so630256c88.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 09:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317758; x=1796922558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
        b=Wo/r6MDwLfpKvDrVthUzQGYKKGz/ylar/Mhnu8xxd0qapEcphmwjzNEbuFgxKo1zIu
         7uPKLTIr3S7Ew0qKPh6YJREeH0cDa2xNsj+amv5hpaf8/VYyd3M5idsSMbTnRfgWokFc
         CNfXbhnCXWfAMih+I0JhcPCJlLF9QqCAMCGpvXgslulN/4KmFYOPq3MxGRBgq0lFFA0/
         VvcyyZw1jZN5KkNrN6rRlXcg0d0c+9yDTs2d1GgL/aBI6FW4GCXBpZ+yTrsl9WuMGjYN
         Z5EW5qBm4ViERAz8n+Ec42TWI9O5dVBy+U+xToyVK8QPwcvVQsw84/HAXw8u+f/2NW/k
         H/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317758; x=1796922558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
        b=thseaO98+VqDSCb+5FcafkWr5Jzch/mGFYJIJ7B9h+Le41xAZgCvqhOgCMrVgCQtry
         Ozqtqrz+ZSh5xVzwk6Teb/DWhHWWZxruR6xkDemPHxCnlLq67RBMu3plQLUeX/Wlw8LE
         +wR75VKWlNHACI80DyVbsp8q1ObjkC/7zrzUu5qU/6WoippAr0ZAqJlXgnUPxKyQmK5i
         paNEapIy0ybxWfPZYkejFLKk8cQ7qZ0KwegQT9BFw+DxZuMydGkntMjy6JJNhpfYVavN
         DAJgW2Ob65BYG2govPN0RIX5IcW1Zc9tiKX9HCp+IyRxwAmEnKxHEUbSCKmToSRPlHhW
         sMtg==
X-Gm-Message-State: APuU4Z9eGKctHFJNnTpd/jeM60X3iCID7/dOnSbs/h5jQQVlaqcHh2GK
	I31msIUjRiWxfOds9dFNy9FBkXg2jO6xkUkaNNHsmF1dyGLD7fXzjys8
X-Gm-Gg: AZFdTZd6Hs0zGS9yQYh6OpGfd2cEC0ocvi7c0tvztF7Sldq9WH9Yrowe4tog0a6uxIX
	p8X9YvI2a5/pZxCmh6wUUz1ZHMCXE/MG1YLf9fY+C6DFx2q7BbnJBo6+k7eyXZnJF1uuq6D9kEN
	wgo7HY/8jc+AaIOKrmNgIzQOjr3KbQ3Sn4cklB85jZWY5Hudwc9Anm7W8jJ78KWV9WH1v4fE/5L
	wIxQbs3OCz79hZHhnVSULC0LMgafY3L/TVdeAYdsmwZ5Y9MmxmqrqApbnogaj7an9W0iTy9zt1K
	Ent7Z6pITMJKn/TYX+1EfVeN4cXHzPbXDL1sU/z4KFJ9x+3/Yz2/HX/s7Ji2P2CYAe2omqE/FLz
	NNw8GCmmHNdSQ48YwjfPQRv8tfTQN3xlsUXaNgU6unAybqcswNUlxqvo9OtXRZB0WEg1gtc9uNY
	yWaYr67ow9xrO1pc8L16ns9D024BVMjEmS7ChbNImVZRvKtWGx27xtNtQYLoi9Gq7f3oGBbikfD
	Q72MnuhtJHf4krWHJRRb7LpHTnrYnr9PoZldb2IyKm4zgN1Z+yt5L+QeceFwSKvnFkxunsrXn6F
	Wm5BD2hWGAAaaK+jxZhNqmnZkTNjJaHX6vt3amDJGcDOijjk1BxU
X-Received: by 2002:a05:7022:b1da:20b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1b5ceba2877mr2158834c88.0.1796317757886;
        Thu, 03 Dec 2026 09:09:17 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm123486453c88.6.2026.12.03.09.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:09:17 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	lgirdwood@gmail.com,
	broonie@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH 3/3] ASoC: codecs: hdac_hdmi: Update codec read API callers
Date: Thu,  3 Dec 2026 17:05:02 +0000
Message-ID: <20261203170741.3873-4-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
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

Update callers of snd_hdac_codec_read() in hdac_hdmi.c to use
the new status and output parameter interface.

Check the return status before using codec responses and handle
command failures appropriately in port selection, power
management and vendor-specific verb operations.

This ensures that codec read errors are handled separately
from response values.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/soc/codecs/hdac_hdmi.c | 72 +++++++++++++++++++++++-------------
 1 file changed, 47 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/hdac_hdmi.c b/sound/soc/codecs/hdac_hdmi.c
index f7922ffaad97..8dad9f1644f8 100644
--- a/sound/soc/codecs/hdac_hdmi.c
+++ b/sound/soc/codecs/hdac_hdmi.c
@@ -241,8 +241,15 @@ static int hdac_hdmi_get_port_len(struct hdac_device *hdev, hda_nid_t nid)
 static int hdac_hdmi_port_select_get(struct hdac_device *hdev,
 					struct hdac_hdmi_port *port)
 {
-	return snd_hdac_codec_read(hdev, port->pin->nid,
-				0, AC_VERB_GET_DEVICE_SEL, 0);
+	unsigned int res;
+	int err;
+
+	err = snd_hdac_codec_read(hdev, port->pin->nid,
+				0, AC_VERB_GET_DEVICE_SEL, 0, &res);
+	if (err < 0)
+		return err;
+
+	return res;
 }
 
 /*
@@ -253,6 +260,7 @@ static int hdac_hdmi_port_select_set(struct hdac_device *hdev,
 					struct hdac_hdmi_port *port)
 {
 	int num_ports;
+	int selected;
 
 	if (!port->pin->mst_capable)
 		return 0;
@@ -271,7 +279,11 @@ static int hdac_hdmi_port_select_set(struct hdac_device *hdev,
 	snd_hdac_codec_write(hdev, port->pin->nid, 0,
 			AC_VERB_SET_DEVICE_SEL, port->id);
 
-	if (port->id != hdac_hdmi_port_select_get(hdev, port))
+	selected = hdac_hdmi_port_select_get(hdev, port);
+	if (selected < 0)
+		return selected;
+
+	if (port->id != selected)
 		return -EIO;
 
 	dev_dbg(&hdev->dev, "Selected the port=%d\n", port->id);
@@ -740,15 +752,18 @@ static struct hdac_hdmi_pcm *hdac_hdmi_get_pcm(struct hdac_device *hdev,
 static void hdac_hdmi_set_power_state(struct hdac_device *hdev,
 			     hda_nid_t nid, unsigned int pwr_state)
 {
-	int count;
-	unsigned int state;
+	int count, err;
+	unsigned int state, res;
 
 	if (snd_hdac_get_wcaps(hdev, nid) & AC_WCAP_POWER) {
 		if (!snd_hdac_check_power_state(hdev, nid, pwr_state)) {
 			for (count = 0; count < 10; count++) {
-				snd_hdac_codec_read(hdev, nid, 0,
+				err = snd_hdac_codec_read(hdev, nid, 0,
 						AC_VERB_SET_POWER_STATE,
-						pwr_state);
+						pwr_state, &res);
+				if (err < 0)
+					break;
+
 				state = snd_hdac_sync_power_state(hdev,
 						nid, pwr_state);
 				if (!(state & AC_PWRST_ERROR))
@@ -1401,38 +1416,40 @@ static int hdac_hdmi_add_pin(struct hdac_device *hdev, hda_nid_t nid)
 
 static void hdac_hdmi_skl_enable_all_pins(struct hdac_device *hdev)
 {
-	unsigned int vendor_param;
+	unsigned int vendor_param, res;
 	struct hdac_hdmi_priv *hdmi = hdev_to_hdmi_priv(hdev);
 	unsigned int vendor_nid = hdmi->drv_data->vendor_nid;
+	int err;
 
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_GET_VENDOR_VERB, 0);
-	if (vendor_param == -1 || vendor_param & INTEL_EN_ALL_PIN_CVTS)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_GET_VENDOR_VERB, 0, &vendor_param);
+	if (err < 0 || (vendor_param & INTEL_EN_ALL_PIN_CVTS))
 		return;
 
 	vendor_param |= INTEL_EN_ALL_PIN_CVTS;
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_SET_VENDOR_VERB, vendor_param);
-	if (vendor_param == -1)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_SET_VENDOR_VERB, vendor_param, &res);
+	if (err < 0)
 		return;
 }
 
 static void hdac_hdmi_skl_enable_dp12(struct hdac_device *hdev)
 {
-	unsigned int vendor_param;
+	unsigned int vendor_param, res;
 	struct hdac_hdmi_priv *hdmi = hdev_to_hdmi_priv(hdev);
 	unsigned int vendor_nid = hdmi->drv_data->vendor_nid;
+	int err;
 
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_GET_VENDOR_VERB, 0);
-	if (vendor_param == -1 || vendor_param & INTEL_EN_DP12)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+				INTEL_GET_VENDOR_VERB, 0, &vendor_param);
+	if (err < 0 || (vendor_param & INTEL_EN_DP12))
 		return;
 
 	/* enable DP1.2 mode */
 	vendor_param |= INTEL_EN_DP12;
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_SET_VENDOR_VERB, vendor_param);
-	if (vendor_param == -1)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_SET_VENDOR_VERB, vendor_param, &res);
+	if (err < 0)
 		return;
 
 }
@@ -1942,6 +1959,8 @@ static int hdac_hdmi_runtime_suspend(struct device *dev)
 	struct hdac_device *hdev = dev_to_hdac_dev(dev);
 	struct hdac_bus *bus = hdev->bus;
 	struct hdac_ext_link *hlink;
+	int ret;
+	unsigned int res;
 
 	dev_dbg(dev, "Enter: %s\n", __func__);
 
@@ -1956,8 +1975,10 @@ static int hdac_hdmi_runtime_suspend(struct device *dev)
 	 * is received. So setting power state is ensured without using loop
 	 * to read the state.
 	 */
-	snd_hdac_codec_read(hdev, hdev->afg, 0,	AC_VERB_SET_POWER_STATE,
-							AC_PWRST_D3);
+	ret = snd_hdac_codec_read(hdev, hdev->afg, 0, AC_VERB_SET_POWER_STATE,
+							AC_PWRST_D3, &res);
+	if (ret < 0)
+		return ret;
 
 	hlink = snd_hdac_ext_bus_get_hlink_by_name(bus, dev_name(dev));
 	if (!hlink) {
@@ -1978,6 +1999,7 @@ static int hdac_hdmi_runtime_resume(struct device *dev)
 	struct hdac_device *hdev = dev_to_hdac_dev(dev);
 	struct hdac_bus *bus = hdev->bus;
 	struct hdac_ext_link *hlink;
+	unsigned int res;
 
 	dev_dbg(dev, "Enter: %s\n", __func__);
 
@@ -2000,8 +2022,8 @@ static int hdac_hdmi_runtime_resume(struct device *dev)
 	hdac_hdmi_skl_enable_dp12(hdev);
 
 	/* Power up afg */
-	snd_hdac_codec_read(hdev, hdev->afg, 0,	AC_VERB_SET_POWER_STATE,
-							AC_PWRST_D0);
+	snd_hdac_codec_read(hdev, hdev->afg, 0, AC_VERB_SET_POWER_STATE,
+						AC_PWRST_D0, &res);
 
 	return 0;
 }
-- 
2.55.0

