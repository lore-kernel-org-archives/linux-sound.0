Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798839238;
	b=LzbBSXA9jIj0vd1UmBFZtsKF59BnLV6EoqxwSLXhF/7OC/pvN2vF+lchyWcxnnsvOBWA
	 SsIFG5KAymB+KwuVhl2c6ytzCledYRxLoXIC2UIc+JhnXy4Kpvwa1LYunr801IKcuny8j
	 IZiHM+QtLlR/zqL1jfvtN8eCf4XwTCZr3xyPnE3huaCSkNKoL5VIhBaR9+CSGkhvl26kO
	 OSAzrCkJqEp8ravVtKmpz6O/uXIjOE3OvbAQ9Y5pEW57aJ+0vwQn8pWCa7v33O5HGsxh4
	 EHPPJUtj4CkggF30pTL9+0OhkUsfdzmqlVjIQhdfmoJso8CsW1ddydRmgirKYdm38/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839238;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=QImCzNxwoBwyeGYTIUr99n7Fr3vlKQSpIhONBVQni9I=;
	b=G48F16Oq96xY2WAkkNymj3DgDk01nGhSRAiisnJMmCbBW37urRbZlSgAOP+ALtq+wJWr
	 WfSv+Q8RR552sRw7yzl4syFSgpFA6MCy4+fAhRgjyH6lj5hFuVYMz8tKVVnA4tD5aS5cD
	 SJaV0kNhVKjp1KGdAHi32QRMc0G7ejOQS27pVBfoN6vqP+a7ChSvhaUVLB7bxiVs0mxZ0
	 FNn97lVCJNXLe8LxcGZj9/0IZFemA+aVLz/WzVKVL8roXmRinoA88wKCoOWU+pigpaYcw
	 0UPVnfKTPPmQmbz92kn1l26VvOz1r+PEIeiEejoc/Owye74LNbwsDnImyxunuyx5Gjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KQNfWQtC;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A272606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 21:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A272606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KQNfWQtC
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 364304C442F80E;
	Fri, 01 Jan 2027 22:33:34 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: hdmi-codec: Don't parse an empty ELD on plug-in
Date: Fri,  1 Jan 2027 22:33:27 +0100
Message-ID: <20270101213328.156823-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798839214; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=QImCzNxwoBwyeGYTIUr99n7Fr3vlKQSpIhONBVQni9I=; 
	b=KQNfWQtCLBN2dg6Sb71NSQCe0wubmbPUz462lvDQrBIQ1hs+j5KEm06ehsn7hxH1Vd7Y3TpUynek
	geAZ22ihwHcmz/wiC92YbTeGbjT0SeABp/vg/Rgsp1/hqtirXJYIjxFn47doOYGec3AJghnx0dRNhM
	TB5nMVt7Vy0soLrgA0poHKhWB1B0vhh5vloD1OASnJr+6BTY8IjkdPJUZxhjLOWEaHdSW8suPW+VTm
	MB5LWmyc2Svs80IB9MsnzSMkd0DSmD9RPikH/aoVoLkIyRYr5iM1mj9bDTA31QDO/EgvBjqqYvjOJC
	IeOmDIARdCH+s6ZfoIwKki1KQbCsVYMQ==

Bridges can report a plugged display before they are enabled, and their
get_eld() returns an all-zero ELD until then. plugged_cb() parses it
unconditionally, so plugging the TV Samsung UE32F6470SS into the Acer
Chromebook R13 (MT8173) logs up to ten times:

    hdmi-audio-codec hdmi-audio-codec.17.auto: HDMI: Unknown ELD version 0

Skip parsing an empty ELD, and clear the previously parsed copy instead,
as commit d0b9e91b87c9 ("ASoC: hdmi-codec: Don't parse an empty ELD on
startup") does for opening a stream.

The messages above are from the real TV. The patch itself has only been
tested with an emulated display on the same Chromebook: a test module
signals the hotplug, and the EDID is overridden through debugfs. Two
emulated plug-ins log the message ten times without the patch, and not
at all with it.

Fixes: 0ecd24a6d8b2 ("ASoC: hdmi-codec: dump ELD through procfs")
---

Notes:
    Developed with the help of an LLM coding assistant (Claude Code, claude-opus-5-6).
    
    The test kernels were based on v7.4-23034-g4282ca8931bb with unrelated device patches. The patched one also contained two mtk_hdmi ELD fixes, which I send separately. This patch does not depend on them.
    
    The test module points the MediaTek CEC driver at a fake register page with the hotplug bits set, and calls its hotplug callback. I am going to reply with the module and the test instructions.

 sound/soc/codecs/hdmi-codec.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca2317296..a1b021b21e176 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -966,12 +966,17 @@ static void plugged_cb(struct device *dev, bool plugged)
 			guard(mutex)(&hcp->lock);
 			hcp->hcd.ops->get_eld(dev->parent, hcp->hcd.data,
 					    hcp->eld, sizeof(hcp->eld));
-			ret = snd_parse_eld(dev, &hcp->eld_parsed,
-					    hcp->eld, sizeof(hcp->eld));
-			if (ret < 0)
-				dev_dbg(dev, "Failed to parse ELD: %d\n", ret);
-			else
-				snd_show_eld(dev, &hcp->eld_parsed);
+			/* The ELD is empty until the bridge is enabled. */
+			if (hcp->eld[0]) {
+				ret = snd_parse_eld(dev, &hcp->eld_parsed,
+						    hcp->eld, sizeof(hcp->eld));
+				if (ret < 0)
+					dev_dbg(dev, "Failed to parse ELD: %d\n", ret);
+				else
+					snd_show_eld(dev, &hcp->eld_parsed);
+			} else {
+				memset(&hcp->eld_parsed, 0, sizeof(hcp->eld_parsed));
+			}
 		}
 		hdmi_codec_jack_report(hcp, SND_JACK_AVOUT);
 	} else {

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1

