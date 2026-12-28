Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=WLL7A1TOS/3TKRC7Pc+dKMuD4amoi4lF7nSHps3SDGWdRPms7TtaMC0GSsNdHuKxuKVL
	 Ic6q/jy+blV+kdzs5zFE2/kFKl6y7S4QAQnpK8DR+4u0uZgVvTpGwpGCwP0f/K81i9AQZ
	 jRWpJ2OY8KFOUGq4aKVCdxdrye4TflUAxJbqGQpDNf3sEITGcl30jhzytLZR7+cmRVA61
	 2aynodxPovKvJTXE6ac8Sd7jWgqupENiD/GZ8OVAI3+WYV51gENMYLF115sCaA4Eg3zod
	 JrTAAyDezhq0LUpQTH3NJDehCnR6Hyg/OUBURLhmgOHWXrZ+86bX0f7O8e8EXL7AY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
	b=yhmfWoVCqAiPZ2fXep3YXgJRWYHJhDlI9fDMpN+DOtHy2k5Jf3Gv6E09qado8gEHnvXV
	 fs5q5pY2Lt3p1lr6OaWsAjj+OVk2EePJ1XinXapaJo3/NVCkTovMa7bSylqn9F8fLrq5L
	 lHoLNPBBPWb+vVH2Naqa/vTYlYryldOyXGCq0bkE1L2k7icsDs7npt0QBHDf/95RrusfH
	 Uu95m9DRvNvi5RLglyHSjvhA2JM4t1onbsEg57M+e18yd8VZeVb2UuyJyn3HtwB3M9mfT
	 oHWvrT4GGflDWO5s97zg/llgmLX9RYEwfhhXUz+o1wH5CEj2MQinobiGRED3kXWls0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F9B606A68C
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F9B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so31809915e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469528; x=1799074328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=rZH9LXNak44eC+dwjKT9dntzwa6nlU4IOYksgjujJ1sd5F0kP87F0wH45NU98D2fmV
         rBYqd8d7CNnW2ZkArhPouL9DQtsG1SCYkIIapxrFS1tc8FTxNkJOdQM16FbinArE9ej1
         hW2tfX8HUba27ZXmavYCpqkbTj+ZwvsKhG85vbWo1Z1cQPR1tmZl6kR//AxFPcBCdXmY
         +ELa7b7tuyqBv8ic7oOR5ULUqYArdmLSl/VJHphBHX4HsAsu+uuDfDwvEEo9Pf8e0ZNi
         1f/pbtAcGUh/VAFs+6ZLAW2G/7J9Kgo+mbWaau1MexEIg8mQYJfEgYZDxg2QXE9DSClv
         eYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469528; x=1799074328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=hxYCADWP5wQQ8xLXMYtANpvlo5uskjys9jG6YRnJtl9fhFBnzC3nmPPdgbvnyysAUx
         yvNmFDEGS0/Nhu2kFBlMKv+bJB1sOe+UcZO5rHmizvwaoYNwe7S1QotbAiLxH4c/jpJO
         vfYYzwW27wQUPx3vAtJFpk42ncXkENk4Jhc7YyeoOTu2sSrK17oLSMyK44LfmreMA60i
         v06H/tArTM/Re0ndd9F1Hnj4iVNhGmVGB4uPb8ntqMt0rVpqTGL0lddh4xQ0lDWm+mHG
         Xd9BHxG1FOyni8mO+rIY5WZxF001uKvILGf6nfc5VysZNSbAX1G97vfADLaytC2OqiSP
         5woQ==
X-Forwarded-Encrypted: i=1; AL+hErH28VtV/aUGkeNIJ94i45txvMu1kgjydlXzWHqceiLSRDnKqDodQWWLemY3BM/F91uM+7OCjy5JF6APZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsRWdW+8ZWURynmQUulwqVJAG2ZO9iFD5AZAnHtsXP+yX9dJ1v
	6zo9sfgAIzADzapgHFiHywrU462PdBOAThbFJNAMPG5RFx0XgU6A2dI9CimebDhfoPk=
X-Gm-Gg: AZFdTZdK+/0CnzGDHBoeNGB+6nBHrotH9lGbdiQ6VVT7gy5QEzR/Joxt610wkNK/zYM
	8byRRoqOFlc4MC5MZuwJtGUEru+80C9lGl3RgIKVVzt6+l/LZX7FuSis2BNk4DPUy60Co3jO4WP
	fvXVsNFkHD/ac9bc7FFHJiZ7Ri5nIgYkRoNI/B/pGOKofuZDUv4/MaymsULrjRFPxuxop93nnbL
	Y6ETFx++Gq1X8DrjziKOTpkvSXzzaP5CmyvoOEQmRDv1lPzXZC9SPIgsmSAtzcK31EIakHuXQdW
	IMbV6tr2UYAWrxjJKlJvaLrgEytXBD2yOPz/simPsVxUpsfP9rcks6IFsNL9ORQOvpHqyF2N1Fq
	gIJc1szKubbMhCQwq8Ytp1SMiFcp7SBUc0P0KJuz6cdMiwwubZYTXzHIcwxtJvlr1TrlJM+4HJ3
	xN4Jl2ASoD1pF9Ywk+1GdQpek0Y1bJ4DI1qvklNu2NgOcu/NWYHncIug6byDPTgt7ynekYxaLJq
	tn/44VTFHP21/fD10H+wJbZ4AaS8AX6qBepF8Vi6Fqn2CBJt9m8lHrkKY8N9HbgIM1GJraM4Q4d
	FTQBmgSeN/4utOwgaCY6lCL7I7yZTOqAPlhIKK07cSj1Vb6EB4N8YL6SYPhu
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr302025975e9.17.1798469527632;
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:49 +0100
Subject: [PATCH 1/7] ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM
 port and clock IDs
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
Message-Id: <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add DAI IDs for the primary through senary PCM interfaces supported by
Q6AFE. Each interface has separate RX and TX ports, similar to MI2S and
TDM. The binding already defines bit clock IDs for the first five PCM
interfaces. Add IDs for the internal and external bit clocks of the senary
interface so DT consumers can request them as well.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
index e6c792d9312f..c690941125d2 100644
--- a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
+++ b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
@@ -208,6 +208,18 @@
 #define AIF_TDM_TX_11		202
 #define AIF_TDM_RX_12		203
 #define AIF_TDM_TX_12		204
+#define PRIMARY_PCM_RX		205
+#define PRIMARY_PCM_TX		206
+#define SECONDARY_PCM_RX	207
+#define SECONDARY_PCM_TX	208
+#define TERTIARY_PCM_RX		209
+#define TERTIARY_PCM_TX		210
+#define QUATERNARY_PCM_RX	211
+#define QUATERNARY_PCM_TX	212
+#define QUINARY_PCM_RX		213
+#define QUINARY_PCM_TX		214
+#define SENARY_PCM_RX		215
+#define SENARY_PCM_TX		216
 
 #define LPASS_CLK_ID_PRI_MI2S_IBIT	1
 #define LPASS_CLK_ID_PRI_MI2S_EBIT	2
@@ -318,6 +330,9 @@
 #define LPASS_CLK_ID_VA_QAIF_IF0_IBIT	97
 #define LPASS_CLK_ID_VA_QAIF_IF0_EBIT	98
 
+#define LPASS_CLK_ID_SEN_PCM_IBIT	99
+#define LPASS_CLK_ID_SEN_PCM_EBIT	100
+
 #define LPASS_HW_AVTIMER_VOTE		101
 #define LPASS_HW_MACRO_VOTE		102
 #define LPASS_HW_DCODEC_VOTE		103

-- 
2.56.1

