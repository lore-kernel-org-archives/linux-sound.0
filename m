Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819943;
	b=ZuYJwfwcZGVMJ9qRiRRnw6TDcPLouEA3/H8Zhdstb1fU5j6r+KY4X8A1fPPKA4pQ3sXo
	 ujXeTLPG93NQM4Y8oudSJnd9QB5ljul2dKN1ntFw0gTffYVlgHsUVBLv7CfzJ9xp9n3oL
	 h2owJRmuIo4NP+emTn/XrKStAe92UAJdjiRxyjp/IHYi+DrqFnP7x6WC7XOsPX4oywWhA
	 Q6v67aJNmaxg6Wyq3yeZyUItlMBbh1gDlb1lzbRSFN2dOOj8xMfsxzvKmtFw8qe6vxKi2
	 pfYfyqtM4pmli2kq8FcZjCLuNZnn3s/rdWhSfQsAT/xP2lwCBZ/jsRiE7pGgmTaVxJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819943;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CHcCjs9+ASrLv4F3VTR/nhzKUlZb0fn2C4hkh6F6PkY=;
	b=h8uYi1i2Jyd7eomj64wU5cHXc1rzCSoCV53vClZpC8kbC4RpXgOgf1EwJHmwRlEmpR7E
	 ReI/v6Bil6Wiwq7pdgb3hgHKdaMhNV3y3/ICy833HdWBZIdgkFzufpjIG9kPlVWgeEHN4
	 w0K8uuONHGqO13MOpAJiKD0gJv3Gs7hCKPfkHNsi3yHB/4A4du8FYDXU2Sy9/xoxX9wBv
	 wfESmLv1XCqtixCv1SbNSeP+4Zw7sYVm6i5kPq9mTx6QcoATmXucnt6A16WHFHE17Q2nJ
	 i/0m88uNm/JQI0nBBjT4HED+cW7UOUaN5Iq65u0iuf/BTXc/f7WQGp1HmQd/+X/gIRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFArq67M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F96606A31D;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFArq67M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819943;
	b=HkgakwKRjKHk5gMQwN5/6CSKGU3rtwSRWejMtas9Yw0MWRe/XBPnFNhAJkfyuuBGCOAr
	 Iym2p0ZiImn2RwNFNRuHXbNeStFLkjUdvKUU+WeNlWMRntq7f7pnN8/RPMlGKPUii6Ui1
	 Sn33IOg17XMoQ5m46odNExu3ahXrd9sDfrbAN7l6x8Xb38zaF4reuXqkKn129wQJPX+GS
	 1BO0emefC1F4jkaZeBxCMtEGYYmHaUZfaBsocIRT35SX1f/AL7g6K7ORfwjBPjkfXndyW
	 4hyRBjqWv1qPQ2IGpPRAGtH6Oka5k6VQ0TjhR1Gw9qIm/uE+ppCnroWZPcBFIDJEwxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819943;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CHcCjs9+ASrLv4F3VTR/nhzKUlZb0fn2C4hkh6F6PkY=;
	b=EESoa7ttEQMWgNiBStO2Ncztr/q4wrNvulnchuBYKEvjt6R88j5E0hPHXWwscSTI7T7n
	 LML87mVQkbDYDnvLx8lLVR8crahARL1z582O35/JH5a2n1LP6UEy/GbuzCnibxNFR5Nf9
	 g/K/DJ5sJweAAzokNJCoRxtKyB8k4o8H59+PbsUSP3wo1yX2wmucQbx6+oyoYu2rcBnJN
	 fMGqMzUI2RX5PpC0MXnMIXWog7IxdLp50aC4Qk4mC1+isNzsQEBb8plKTnFoH1oloDzOt
	 OC80pcBf/JFpzQJGt9pi+OHXUsIzW/A00yA0BiJmRNivpbpJjF/zh2R2XlKvGZR4eiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEE181F00A04;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819943;
	bh=CHcCjs9+ASrLv4F3VTR/nhzKUlZb0fn2C4hkh6F6PkY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VFArq67MCLmKIcVHyCMStFQBfmUw3a3UjCjueoSpxEDYDZU/nPIE+1u4OtTI/XU4S
	 tGEoGG2EN+KBYo6K4KMvV3PVHdE9AXJrTXJ4d9bICHlNuIhPqetf4YjL1HejxlBItg
	 i60giaMQiQ3+r4TYbJ62FlFWNrUpUo4bhzrx+69gIIl62oCPem0axF9oPatXeBeTd3
	 MzmGgaCqljrKtMDmS8FA53H30H45jgUj7TvY0DUvtuwEXfd2a9ujB17sBotJXRbrM9
	 8j/If5MK32nRXtaY+p9HL2PVZabBJqm4A+GUqmKXwYUXKPmxjY6bJRtSeK0qS0mjqd
	 2+aQCEDDP98qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB705191B;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:39:00 +0000
Subject: [PATCH v2 1/5] ASoC: Intel: bytcht_cx2072x: Disable jack detection
 on exit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-intel-jack-exit-v2-1-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=2298;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=1P6YcZ8MIvJxA+Rbu6GkzyOw/Dzku/Iw0vvw0x31CH0=;
 b=PsVaVoV/o4HDeOc007V3qx9l26FgE6buKBNLV/fijvTHRS4QHMIKLimUAx0ELbQ44fNgOX/Qr
 aTWhEOFUEcBDEdrMAKelmuJOodMh8Qa21kFknc9rlX/kFDNc43HM7Ra
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_cht_cx2072x_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

The snd_jack behind byt_cht_cx2072x_headset is freed when the card is
unbound, but the codec keeps raising jack interrupts, and the jack GPIO
that cx2072x_set_jack() added keeps reporting them to the jack.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/intel/boards/bytcht_cx2072x.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/boards/bytcht_cx2072x.c
index 0a7e6d2e37cb..ca7442fa5cfe 100644
--- a/sound/soc/intel/boards/bytcht_cx2072x.c
+++ b/sound/soc/intel/boards/bytcht_cx2072x.c
@@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_runtime *rtd)
 	return 0;
 }
 
+static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(rtd, 0)->component;
+
+	snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_cht_cx2072x_fixup(struct snd_soc_pcm_runtime *rtd,
 				 struct snd_pcm_hw_params *params)
 {
@@ -196,6 +203,7 @@ static struct snd_soc_dai_link byt_cht_cx2072x_dais[] = {
 		.dai_fmt = SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_NB_NF
 					      | SND_SOC_DAIFMT_CBC_CFC,
 		.init = byt_cht_cx2072x_init,
+		.exit = byt_cht_cx2072x_exit,
 		.be_hw_params_fixup = byt_cht_cx2072x_fixup,
 		SND_SOC_DAILINK_REG(ssp2, cx2072x, platform),
 	},

-- 
2.34.1


