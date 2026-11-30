Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001629;
	b=C8k9ymmJuOENyUoj2bDAkNBDczGCWS69EyccLlVZlBSNhJo+CVp+dhV3NrMVrA7dkSdN
	 UIXpgUmadGYipFjmSxEYaJWjegmWooLmfeI2MAU3pVnF/hFQuChc7ufNwZ56WzXMyaciW
	 hm4zu7Vd/P8twfozzGl1EhRS6WXGmD/4zK4sQ4FLuBpRExClBTn+9SJZZWOXyeImq7eLW
	 Cz/n40iBNUkoeOrem9DyswyHXi9X4L/l9V5gS4Jq0/oows9k+47F48vrsj2P1ywW2vRe/
	 awHZjCx3+DZlAmbho4EosvS9FZtqxcKnn4W+ikwrrOCwFkhDTwvjkH7a86q6/ucc8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
	b=g7vPyIBPE8+VM63IkKO1XaNK6l7jP4/vshvRGyxmpqRYBgUlt45y9B3vpz9B0BMdB+ZK
	 1FnVE37ZJ0rsD23UWO2nHpw0zoHs5uqZlSkSvrh8Zrpl1lJqd0hqAi0l9mvqAc6VK7uQi
	 DYmMrm6hl2hO6yWih2UgmeiSoXP/3ZjfGA6bnm5f3ms4a7QUDNtgkiMQLWGkagq1k67R/
	 hNQqEutM8L6b2DzGCJ+cTBV4t98psrJ3gVkeg5gNyIfh5zT9Zlih3+rIsRvVmt1dbqRdM
	 6uVWB+smD+nkEOLmy/RLO2ziduXxQgXPSqll3Vf3Bvnh3xKUpkMy9XMqgevLNl6Sqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B444A606A33A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B444A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5673856f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001627; x=1796606427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=G34jNBOOzPjwYVLMv+2+5dhQENwonnmYE2zhjkj/AyhXPxPyQV2LV/ZWrJPXE/P41B
         Sr8T5Zjr4IjyVmWhqG5gcYyVPErZY8OuwR71hOKcDWx40AxTJ7wU+EzflQw5H6KUJuR4
         hxAvbhj5uB0VySphvgA+n3iOtpTIFpeuQ4SYgZuv8ys7xi6uumYtBQdOB21LH+BoVeHH
         wfLjksrOm7TG7krbGIne0AqZuiLwbOocxW6r/r9lR8r8qbrI+kIjAN9lE+S/74cLCDr9
         0k51437r0f8iZeRQ7TnWWe29gTy27w83fuWCpYvyh1isKVeZLbmWbaoxSdyOfCCaLuH7
         yl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001627; x=1796606427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=pGspCzefJB63AeELaysv0VoJttXcylPvn+2MM2h8juXvelvPkaEFMqbbA0lMfjQ4ji
         SkbDcY+kzo6uLIkHUNHgVmfZ1eQoUC+VXJzf3gFoXT/lO/6pr29ch+unXZhVqxVxkzJb
         ouBiPD4ggzLuYKwRjhkEBSBLEBBjdxNRIczaVvpZKSbyojfCY2cB5Eqx3/jIhMXw/DZ4
         z6kcxBBxSA0wvyetIqgaz/JaBg1atbUb9AyfuLof5wDFvJ3kF04+QGldyvENJr0TekTe
         R86fmt8v4oiFlRbxn54VCWQB3CMCn6xpOJ422+IRX11/lmUJc/LioXCg8VHqE061bgwX
         EjwQ==
X-Forwarded-Encrypted: i=1; AL+hErEnkk+xkE35R5AmRv0DR7e2gn+Ehw7oMWfM9DUIVKX6wjhfONrD00gVy5sGaUGE4UNZl663JRvEl39SZw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gtn/VkQspQZTwvxPckqkcSJCNMk/Ldj0ln5V0BPFh2EPi+UV4
	xjwoVGtVuTgaTrakDT+ah2G4gVBhYc2NWJKsShFkVz3tc7e5UUrF4e8=
X-Gm-Gg: AZFdTZeQd5ZXoyteuGzwbc8moOSgyrvoQFP2Bn5YFmd1yoHZkHRh1W61oK7qJqV6vZA
	KKmuhuCuTOynLTyWoAeQZjOlxJUdXqhy8A1qyc2pc0HP9IVbHb+tA/ZbLnsiPma5UeQvhLWa87G
	m2IsxKjhZwYWKshppYGlrwmVkqJzGxo5qak3h198R/bHRh9fH4VwEQX2fk2v8CwKv15KY43Wvmu
	gZag9+5Cjjad8GlLuaccZbc3jMS1knL0Mye2ryKpNEpFMMfWPQSR6n6AQYfulf9ubVaGQ2SUj1F
	khumy+sbe42l6bKU+mWQp88rmmf4HAnYv5hJyV+KYShElRdVCKH3sdRCeihxxMLjoSGwMatzaL9
	16hp9GE+sW5c2h/gl+aASDQTf3lLMc9P9ckT2Ocf7s8Cb47FyqVZLu9T7j7DrWjpBlCHFzCDJnT
	H5w9PTzJo9u7LR6BV9z7o6GdFc+Z0spbIfAoikqRlpEG1cqV5mMH6Q10QXsFYrJ0J/0j2DBN7gn
	jS1WFzUyCUP0cO8PTvhvw/13pLLjzsI44PgFwMStb84W0hDQssiuZO2Y/nPhCiIHanyib87w52v
	L2HqAvKt8XQfWbTwfTqnhEoezpd2mGMOCEDpKa7zVYuIFB++NN10qA7lHcE1a90yuCfQ9TIEy7A
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr633558805e9.3.1796001627219;
        Sun, 29 Nov 2026 17:20:27 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:26 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:14 +0100
Message-Id: <20261130012014.181326-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Use the dedicated "arduino,monza-sndcard" compatible with
"qcom,qcs8275-sndcard" as fallback so Arduino VENTUNO Q (Monza) matches
its board-specific sound card configuration without relying on the
generic QCS8275 sound card data.

Fixes: 70e3a6120ef7 ("arm64: dts: qcom: Add Arduino Monza (VENTUNO Q) board support")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..004b847e8571 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -62,7 +62,7 @@ hdmi_connector_in: endpoint {
 	};
 
 	sound {
-		compatible = "qcom,qcs8275-sndcard";
+		compatible = "arduino,monza-sndcard", "qcom,qcs8275-sndcard";
 		model = "arduino-monza";
 		audio-routing = "IN12",  "Headset Mic12",
 				"Headset Mic12",  "MICBIAS",
-- 
2.34.1

