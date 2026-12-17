Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489965;
	b=F/6UE7ruAJ5Zf0WwJgyZ/ExiZru9XafGDUar/kloCtbfTzT6/jHIbVn/kZvsIZ/p9IX/
	 wskGQ0br2yNzT2WhdZIG6KkWZUGnixzEggIEkGVmKqUX/WgvmLad/qdk8P6jvDoWIdfWh
	 2Xmolead+m2SyZlRPqJJXeNDHS7k9b9r6gFJGs6IGUUyBKEefv0utELogOI1JtpCpiKz4
	 2Fal0ClisgMqMuI/k+yiMbyLfPh0pM1oZNmHrdXJhw8gzhT8BUA3zLxn8QWTkKogb532r
	 TJMJHNBDeJEg1zSjcWF+JlfOufMeUMWIVoeU7tvXpaFhaIU3VR4Xq1ylt6lTfC+nTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
	b=FSmGdPBV22WDW7wKx98ftZdpcW4Z2dXvWKnbrojLdGRG5iItwQgd61H5Gpk0vIFbRsPN
	 AUq14Jqa4YQ8bmbL7TurDf3W6EqpV6flUx8rwEIvC8rxI7AeGw5dgkGQfLShrbfQjAVqP
	 gal9wD4BoyPfou4tr0FQk/0jTHbxKe6iNWPtGGfxuOi22FKooVADvlINkodLR36o/Tpaf
	 zyQmqpFLFDYThIaomoia2EnGdj3sNfXg93me4dR8gIKvtM0U0n5xzEVCvgz+tgh36O0uD
	 OynNjuE4qotHmJhTOxwlqQRNmDd2xjT+zSh1xckryTCDukiz50BpGOTeDMgCHMoygGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjV7bE;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CC7606A320
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 06:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CC7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjV7bE
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560211b9935so5128831cf.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 22:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489963; x=1798094763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
        b=nlDjV7bEJna83aIh4rzsCtWtUXin/KFrFuaTPYm9gT1VzP5t273qDw1xXbdl/TimXT
         N48RoT1cVFIAWPpIvIAIBUC3RYWpDNWJW+AorJ//2G9SV2cUxw4HK/jkICcpVDEp8N7d
         GP4FQYJJbNsq8M3Us8dECiJUK8zVmdXvbCBqrgh9rTGnVwQ2jzkj7Q9Y5FTn+ZHPSUSj
         ApouOlZrYCrRhdFN9HtKr5Y4WejxmqpTfPViCxnI6KHYro5wwwQQ7tNRMoLOL+VqKCqs
         7++RYtofAjZYu0SvDXcuRrhxDt9gdhzGRUZc4qo9aUdRmT4S6ogTjc46kUQLn7eIbqFU
         0uIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489963; x=1798094763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
        b=unP2bfZhtNsoYZb2XlPZGTWoLDP+LojYB+o0/Ay2aIufK537QKnu2kK3CE3Iu5GAto
         mHhE4dSzRcWDSHz8r5u3rVsJE7EVDbeugZRSNiH+YIyAnRQKJovF2e3OTJI43+th5TFd
         9vYCoQ1WsO2Xkg0179rA1S9YvZznL1ns9RB8RM3XFUQ8qrW468sFuWqP4HeOIYzlz2u6
         To+kIgzqalO8kbY1mJu42eB7dFtMo8yaPs+UWVx1p9YPIr4dneC4Vmf91fZbo6MgfXy7
         W+I0wn32gShVrzj0mjx3QdMp7XlpL8nurLad7C8tRYeK6ROF4hq7i6DhuBTU6yW6u+Se
         j8iQ==
X-Forwarded-Encrypted: i=1; AL+hErHQtnHGZYtNZVjo1NO+WdhfS09wy6zyuK/wqKucv69Nl1rbE6dqy/Xzf/EttNfnNIt+u1X/WYsmNSkSAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFH/dHqhuj/YQpehJeCkPGQL3SkiFJ/jEJY8yPUZG0jZPGmqBUW
	V3nOWrapDW2+lRuPTGN4J4kT0bYKfeN6hH/OyYWmEqNgQ2PvjqodxZoF
X-Gm-Gg: AZFdTZfW1zblt3SH8w2HBNj1JaxdpZAlTdoX5pbL7dXvAu+a6d+ZfOHtlvcUpNLpNae
	C3rLEsX1doXRe1tMHVcey1NeCQOvrHf0e0Bg4rU+1YABjYV76wIHVmn8zGR+46oScvLnwTgMN05
	raC3MOYGr7LbfEBEWxXd2mZ72ej7tE3lRM2x46D6zc/XrShw9vnL6tMiY2okaQlQtSRBL2p1u9M
	zwWMSyY4YghvnTRP+kpjNvPb//8pnZuOuWujP26bGBZpY8kDMYnzHATFVMDWrkrRP7kT/zDupmu
	ntOV+27bN+x2O0L4a1Q29qs/WmLXBo7TByGTKj0a1hW5U5xyPBC+xZfdQwoQA2XDClGnen2YpB+
	pGJtiYCjPzmZq6g6AvOfeKCkzsPrah3mhaBuh/pvztRJgZ7himUhGxE3oEAhZoOiVVZjhDqbjdi
	JB3e/DKJF3hNyB/s1eXC1XeqrGFA+k/p4hO4KF3KVUDToeUhXSTNK8pTgbZywWkYmPC7Cuyajff
	bDVYdqKzJDHp16DAESQmzGvhRfGFVOuD5KBj/Ym6fQHz9SSV2g85k9SH+30aqfEnBIo+xzElniP
	tea3ri3OnpdxKtiP8JsZUGrmlCExtjrerXjP/+lLWkyhqGG2VLfQq55noJLalCAJA3OwxBgzJRH
	Z2q/C/Vs=
X-Received: by 2002:a05:622a:408f:b0:55e:c53e:6b59 with SMTP id d75a77b69052e-56050b04937mr11111801cf.77.1797489963049;
        Wed, 16 Dec 2026 22:46:03 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm36813636d6.4.2026.12.16.22.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:46:02 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ASoC: qcom: q6afe-dai: start the DisplayPort AFE port on trigger
Date: Thu, 17 Dec 2026 11:45:38 +0500
Message-ID: <20261217064538.73952-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, starting AFE port 0x6020 fails with -110.
The CPU DAI tries to start the port before the codec enables
the DP audio clock in its prepare callback.

Start DISPLAY_PORT_RX on trigger and stop it in hw_free before
codec shutdown. A timed-out start can still complete on the DSP.
Try to stop the port before restarting it after a failed command.

Fixes: 98a8920e7b07 ("drm/msm/dp: reuse generic HDMI codec implementation")
Link: https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3jagexal@6jdg6h27eofw
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 67 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 63 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..432b97c95914 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -31,6 +31,7 @@ struct q6afe_dai_data {
 	struct q6afe_port *port[AFE_PORT_MAX];
 	struct q6afe_port_config port_config[AFE_PORT_MAX];
 	bool is_port_started[AFE_PORT_MAX];
+	bool dp_state_unknown;
 	struct q6afe_dai_priv_data priv[AFE_PORT_MAX];
 };
 
@@ -384,6 +385,21 @@ static void q6afe_dai_shutdown(struct snd_pcm_substream *substream,
 
 }
 
+static int q6afe_dai_port_start(struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	int rc;
+
+	rc = q6afe_port_start(dai_data->port[dai->id]);
+	if (rc < 0) {
+		dev_err(dai->dev, "fail to start AFE port %x\n", dai->id);
+		return rc;
+	}
+	dai_data->is_port_started[dai->id] = true;
+
+	return 0;
+}
+
 static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 		struct snd_soc_dai *dai)
 {
@@ -404,6 +420,11 @@ static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 	case DISPLAY_PORT_RX:
 		q6afe_hdmi_port_prepare(dai_data->port[dai->id],
 					&dai_data->port_config[dai->id].hdmi);
+		/* The DP codec enables its audio clock later in .prepare(). */
+		if (dai->id == DISPLAY_PORT_RX) {
+			dai_data->is_port_started[dai->id] = false;
+			return 0;
+		}
 		break;
 	case SLIMBUS_0_RX ... SLIMBUS_6_TX:
 		q6afe_slim_port_prepare(dai_data->port[dai->id],
@@ -438,12 +459,48 @@ static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 
-	rc = q6afe_port_start(dai_data->port[dai->id]);
-	if (rc < 0) {
-		dev_err(dai->dev, "fail to start AFE port %x\n", dai->id);
+	return q6afe_dai_port_start(dai);
+}
+
+static int q6hdmi_trigger(struct snd_pcm_substream *substream, int cmd,
+			  struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	int rc;
+
+	if (dai->id != DISPLAY_PORT_RX || dai_data->is_port_started[dai->id])
+		return 0;
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+	case SNDRV_PCM_TRIGGER_RESUME:
+	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		/*
+		 * A timed-out command may have completed on the DSP.
+		 * Try STOP first, but let START determine the result.
+		 */
+		if (dai_data->dp_state_unknown)
+			q6afe_port_stop(dai_data->port[dai->id]);
+
+		rc = q6afe_dai_port_start(dai);
+		dai_data->dp_state_unknown = rc < 0;
 		return rc;
 	}
-	dai_data->is_port_started[dai->id] = true;
+
+	return 0;
+}
+
+/* Stop the port before codec shutdown turns off the DP audio clock. */
+static int q6hdmi_hw_free(struct snd_pcm_substream *substream,
+			  struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+
+	if (dai->id != DISPLAY_PORT_RX || !dai_data->is_port_started[dai->id])
+		return 0;
+
+	dai_data->dp_state_unknown = q6afe_port_stop(dai_data->port[dai->id]) < 0;
+	dai_data->is_port_started[dai->id] = false;
 
 	return 0;
 }
@@ -730,7 +787,9 @@ static const struct snd_soc_dai_ops q6hdmi_ops = {
 	.probe			= msm_dai_q6_dai_probe,
 	.remove			= msm_dai_q6_dai_remove,
 	.prepare		= q6afe_dai_prepare,
+	.trigger		= q6hdmi_trigger,
 	.hw_params		= q6hdmi_hw_params,
+	.hw_free		= q6hdmi_hw_free,
 	.shutdown		= q6afe_dai_shutdown,
 };
 
