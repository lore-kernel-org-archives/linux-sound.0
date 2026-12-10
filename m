Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913579;
	b=jDjRprx012RJcNZtbHV/in7kx4EMUh5rfgNQ/0CSSyCnAKeYsGWyOHJThmFECREMkAIm
	 ghnV0Zf3OhYpmnJbezuJfAeIR9Zh2Hq2Jm+tRodtSwOWbf6mimgprvTV0SLxTBta2zllJ
	 nlT/u7iteo8znK7NrgYvUk5/5DtBilz73VlDPVT+PjQU/OMXwKRSxZX1Z5mLS3jaN4uNC
	 HTcGkn30nIrH5hpWSDkrDkJQFVOtT8fSSEdfXLJrWVD4tLo1xWnXnYaMNiTqKDbIrD4Yp
	 gEP12rk+0Tbs6xRtHl/NQQmDnstlBkV6xWucjWHAYv13JoosSa6i8O4gWxhgAAvBJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
	b=fM+6+7fWug1dW+ROWX6A7LNJ3dZNWBLFE3Aek2y4fSc6Q1i9XyMGl/qLfDzqyEkSzhsT
	 WJBkAw8YhYddtKYooap/1bztBIjonb1DqJcnAo7cFn9NvoRh7sy0zV+pwOoJ/HvXOGm3p
	 CHkPNjekTyCXRnzPuC8JzETxUkEKxje9aDdHzasPP7f8qncsH6kpTyVCHZdjklUd5MRnJ
	 o1IbPbTyF08LFAY4GW0PogkoJ6ZxQfvMP+uxjM3gpDttVf8ydIJ+HeT3uWTEtlCMuEoDv
	 4ZmnmVEeTopwS2zF0Ud4uPfuFwAewglJpbP9pEsHTyi9rbkvGYebTecrcKz6ae4Yffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DF3606A33E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DF3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16684495e9.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913577; x=1797518377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=p4Q6BeucFBXC3Pepz0QLuVrRJycTDXFHNgYlCxkrXSQtqknAx9Cr+8NFW/0gqXfk7A
         idKGEXNrdcC/V3QZk7TNqzTBEZ/HJiZQNFvooDUzwbDqmkxZaX3qAfuosrrOzk3q73QC
         CaCVP/kiaBQ91KkRklw6ONoyX7WRnHdUEbtHqZVqwrlk3ckagoP5VfpiXSHiVHxeF4nu
         u7bFIcDCB2apv74zn/G0JVAtyHsVcKgiVz0UWs2+HvFIHCBKKEhIAFBd+Gj+BsHWcPWd
         isJdNqFi7CcTqAK0DGLGBg4XVJUuHQz3EUAqd833swH5rvE4V0wjZteHM71WmfIFeVgT
         /Y7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913577; x=1797518377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=0maqESjRCM4LC/dUnD8Jj0DiK37dm1ZjDD0OUf8I9+KlweeU3AGZ0bElIG8LoxskNf
         rhAX30AAjketHhD9ljJTdK9r63Ce1U65HLmKK3CDM6e7gT3rB+AmFUpDJkD29lFAccl+
         GDPsRaocK1ZzZms9C6n7LZEPJFeCKR+okHLUlSPNAOYl7UAk9w1IYevY5r/+4LPzDj8e
         LIw8g9DoeGF3tWqgNzkIMkidxQvu0wIfY7se4oXNLYEWEaEpH9Ykhw7a4QA3PaeGPtXJ
         OA1i0ixnF185PslszgYPOzhcNHWbekeH4klg3S5p80CpPe7maJcYjah//jHt+p3Ls6n8
         sDXg==
X-Gm-Message-State: APuU4Z8e/v2uN2611Fint1HmWYCTf59T3gpjXm9Og6N7APgwq3nDLRtG
	EX0gZH5lX3tnnPNltA/Iv9fLR6h6LQ6MG83XkWDRBM9Z0oBQJE693M0CdY3zv3KB5VI=
X-Gm-Gg: AZFdTZctjkNFj+HZsR4Oi3j+3VRDTcENTut90yLBLKuM4CBZWYjWx/R3dAux/SSwcd7
	MZhW65tRuMsCIr/2+ODq21SAT+0rIN4/+oqB+qbQ7YZ3fyq5yFHgScQMgz++hcG7TZqjvLD89/1
	nEO/4A8RDoQ+SqCr+/EYOOwBD8Tm3ZdBUob9WHXJ4ho17mb43yW8lYSHezL66fWNNx7QQrub9z4
	H2aqxF3Mmhdx6r1iESvRK8zzpWwFfNljG4J5iXoM8bXLAh1wTQ8KU2rIpXsaDZz2njbxnHgyaru
	FSn+qNhuK3tomSX2Jgor6JcMYxeoJemAX9SPT2IVEOp3qAdXSskFjL96i6LjISWAX2/krI73WLa
	MlP9qTWFhyV1l6yM5CmLaR73AIp1iIbCsY4YucuzbQsAmWmLYW5P4nDLRHY1a6LAJQ/tM/UmJlw
	oMN8s9UPN3KmGgGwzKKC5OhQXJcl5YxzpFU4kv7/msrou6fHnRgO8c07deUVW8SjGQh9gHkLp4v
	87yvew0mqn0p79ykgqWvZhO0zQFm4thHpOPHiRnUdXdR5FKIT3I9PJbfROltQwge4pBzdlnIYGL
	Pn/hxCc5YpBROvkenVaH6uQFHmqHkDpkj14Bx818OC3fBgF8ZxFqiwR+9eFyA+n0NrZWKao=
X-Received: by 2002:a05:600d:82e2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc1b81f05amr53638295e9.31.1796913577283;
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:25 +0100
Subject: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=sLZWS1P/bBMPoFJCtwcGHV/l4XAIljKHXqNaiF+Yyg8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmgQzeIpB6K0qyDa7+Sh6DQv0OwMFI4GpadLAF+
 EOgEo4aJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RjcD/
 9rLDHm8kcD4WmMhRs995mlLzGo/jMwirLacGRoJNZNmGPGuxJkTZ+HbMrXCnF0MQMeU99FkqhV8S44
 m1V+9mLWUzyCXkfFNR5+MovXGbu/D7M40NLui4BosjXTCvkWqxXaJjIShwun9JWxBazqCMHDx2h1rY
 IJXtvHoDCeNvoUp0nGLBhNPGJWm3zV9CqeZDwFGcfLu45XcYehZ4Q4dz244LUQaqgmHiMnooaUHpbn
 ufw9gPdNh+gkv2n1G9XptIF4lyfjQnmVVFZAOnePcxCo8GT+Or6V0vjIi9rk2c1iJinsACjUDCy7B5
 nPycg+m5C7y2klHBx87OGPbZNG/4OxNssKuG3UbDGiM9FGiz4QxbAD4B3eQBGTqwHaOYdaBWuXHbyn
 lsCCFWNX91MtG+brsYYXQNmDdHlYV6+nGW8DSwXdhzwMtzHQOeeXkN7gNuwF8yMsmHtiF+vacLitKj
 2rVxFOPSUZ8OaSZpv6gybrQxJQ6Vu9ZtDqcdU7Kb++mTHCyfokJuKBbxxqzL1LlTWsgtbfdgKy/MHo
 ddROnp+B164WknuiJs2AUR0hS/kuJ+Egw7Vr+FyI9aFHhtoTllLTk1T7Te2MlJ8HObE+GrINnRsDcR
 2DuqijRt5TRrAl4Gehw5Zufk7qQRmW3qXLcn52Z3rKgYkGlWl+ObMEMqTWog==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The headset jack is freed with the card, but jack_setup is only reset
on exit for the links using the codec jack setup, so on a card rebind
qcom_snd_wcd_jack_setup() skips creating the jack again and attaches the
freed jack to the WCD codec.

Add qcom_snd_wcd_jack_cleanup() to detach the jack from the WCD codec
and reset jack_setup, and call it on exit for the links using the WCD
jack setup.

Fixes: 295aeea6646a ("ASoC: qcom: add machine driver for sc8280xp")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   |  9 +++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 15 ++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 9116297429ec..5a4c4dd1cb1c 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
 
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
+{
+	if (qcom_snd_is_wcd_jack_link(rtd))
+		qcom_snd_headset_jack_cleanup(rtd);
+
+	*jack_setup = false;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
+
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int dp_pcm_id)
 {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index dce66a9e5f70..6ce8aeeb9ab8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -29,6 +29,7 @@ int qcom_snd_headset_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_headset_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_soc_jack *jack, bool *jack_setup);
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 int qcom_snd_chmap_to_q6(unsigned int pos);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..e6c95ff3e829 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -567,9 +567,22 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	const struct sc8280xp_dai_data *dai_data;
 
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
-	if (dai_data && dai_data->jack_setup == SC8280XP_JACK_SETUP_CODEC) {
+	if (!dai_data) {
+		if (data->priv->wcd_jack)
+			qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		return;
+	}
+
+	switch (dai_data->jack_setup) {
+	case SC8280XP_JACK_SETUP_CODEC:
 		qcom_snd_headset_jack_cleanup(rtd);
 		data->jack_setup = false;
+		break;
+	case SC8280XP_JACK_SETUP_WCD:
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		break;
+	default:
+		break;
 	}
 }
 

-- 
2.34.1

