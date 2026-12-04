Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399611;
	b=F7b9YusYeLptdZYFK4Eap+H9ienWa4YIF5nGg+ScVgjTrjUmLbOBmeu1cZXX7OlxKPdB
	 ePz+IL6y5Ss/SNjt+P11LBvADz2AKk50Z0yA5gX8io5fA6LubjU4EapFfacPE2th7z6+T
	 8X7yQ6Jo8iJrL5bvpg6YMOZmTMwww6xIxO+JFTRAmXoiqKJBnN24YQbNYPaMcH97SyTUa
	 AxBpBDY34UfOSzTeNtTfpJSfVCzM4vjrKxMwVG8RRrgVdpQ+/vdTZSa5pYNv/oAnSIcUG
	 Hc5BJxiKPOsormEncMYCYEonmto3s/3Zj8M5LDzQIIiqemD6+U7WqJOXmin4MS9dZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
	b=kGw/1bhBFf4O8rl9kSvp9Kjyb+ZTSh1HEiikJ1NYLNsdsdBPDDhrBFlB+rcqzli8VVXR
	 6ykaqgp6GnJ9n2SBxg+OwPA8ZPotpH27Q8zM9IDLmfhSy6z5Wa6WD9d6QLmts/s1GqFQF
	 qHd8P2qs8a46Zk1ruD8nPGdpNAhn2PrEyYo+RYb4aZZZFQsPxO9EFWoZwXofKEUAaAuIW
	 SRNGsOEESOZyJePc0UmojitAmNFgpy/pnjm5ALJXsLPWbU9c+eu6D4Q41/3WMxSethyQ5
	 6+yx5hX9OLPymQmz2jGCTkUAGxPTFtTUqPVij6CtjUd/5f9NMrGGRRYDs5qR7YKY5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BPo4YLbq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7160A262E
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC7160A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BPo4YLbq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso855293f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399609; x=1797004409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
        b=BPo4YLbqiWAqEHWxnHCRiBdwCc8JW2x1cQ6MURZCNMRLA78TJ99cYTJNtos2JWrEvN
         T5a3UVYLxx2byYIe1bPStz8pOZFvidFokiWKDdOsp/8HCANFODygNyw71Ruk2DHHPFND
         0XFXNE0ULY8VyiLtjF+8CACoarLJuZHXdCDw1LDav3mayFoe9f/mNQV90ZNvn/XWQatn
         f//bk3C6b7r7VbsSy5sapPTmFi3jCz/M4Kri/n62wl0As6WgZpOe8cy/LhNP7m1PRujn
         C0eF6dwSr7Ryg9Pc5UNRbUmnvbNeJc/bjsZ73en+g7onYl9TVbxczUHPhEHx/1Vyy4uk
         dhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399609; x=1797004409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
        b=xtrtYcOTgwGdRr8jdpc3zWLUfPEcqC3ZH4SzcnZOkJOlsfTl9X6/o9JVLE6aOJFW3N
         boDqSfB5LsNl7RfRqZ1p1J8tyWA5HDK1X3AG4dKCMj+FaKGHPXNAXS0JMo37Z+qPdaxG
         Jt+NIAnuCK+PrwmxFym48oSmZt1R3JdaUU5HvVNAn4ZD0G/R/hvjhUBi+e83pOFYY1wm
         N8MmCyPe7xaQSSJ4AqxM+CzoW3mq2F2CMaxu2UHi/MRPpc3Hlz7F2YBxmnXOODwuzs6v
         o+3STRjqR5OTsD/8gLK5RsoQ5A4JCgO4s3A0eAKFm4nUGlVgSwPtiyvAwLQ2LiFE+TDY
         odSg==
X-Gm-Message-State: AB4q+uEDxfNx/IAVCrHfHjixg4ybJ+w2s0LhZSeTSikZLx4oxaqKDjDe
	ll4ohddaZeE6xg6QUbTIZ78m8bP7F5En+La5LI6d6jF+oFjZTo3yTer8gv3uPuiWGa0=
X-Gm-Gg: AZFdTZcMnFscshyfoz6STZrJp5qAcXxeDQz+pZlyeTreARmNjmhVw6xSa+1isgu1hPB
	YznX8RucvKxlYGftjq26ghODF0FhWqwf+Iw5mfJWdP1yfg3qgex7yHHrQijrmxqJ1WwwmYmFKBc
	Gj9wiH9dD60Y/aoMZOzemRhW71/K0Y40YltlDFl3H2SEkkDiZ12mTUgb7tWgtx3Q/C4ZrFyXbH3
	ZpV8kji6QU8itCrRk0ZBCKg8hkJ1dH3fXJdKX6C6OCS/O/VF2qVluxUXl/qa5fFBqDmVozj+sD+
	r8dhVm/0J/qjyFEzZ2X8QWFM5tzjedl0upBJ7LIdOE5qbQHo0yK9HBAwk9iksFj/iuz/xFGxgzK
	mRmwFzo6WCVwZVIfLKxWxg2qLcjns/ufRVQxYE6KVaz2V0TfxbvaFFjhGTCYPvSwE60NMPtz+uP
	UtCuGC4oQyyFuP2PkHmsvy+0S/lLcQBdhNa1Sfto8ity7a9+x9Pc3EmTzi+g0evDMb0pvX6NOdD
	1b1ARcKn6W2RzVnmGlLAHnxJAso/hwjXffAboMfWVaegr9CPghcg9qN/5tGkwF/jIFqmN/+8jM+
	myK82mrbxqU/mpTU8A1bBHO+XJH0qyHFBjmNwQ9BdmtUFirrBA==
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr3555535f8f.51.1796399608904;
        Fri, 04 Dec 2026 07:53:28 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:28 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:15 +0100
Subject: [PATCH v3 07/19] ASoC: codecs: lpass-wsa-macro: handle the macro &
 dcodec power domains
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
Message-Id: <20261204-topic-sm8650-el2-v3-7-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Ogvpq39isMkCt4R0DK/nkMfPZcXXRXfXrfWnaEbcUC4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsG/sQyO6cc/leDUgd+TxtkzVx5S7jZ7QqAOEC
 YnAj1/6JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0ROgD/
 9rju9R+y3o0yp8w0SngUB4+URS/YCiGXUjEH5s60Gxayew5a1osSYkgYlq4l/5l8J9nCNoecbe+GLn
 /U/fwbIml3ofLF2jxoM7sKJrtel85Te8T6ck5F4Ucj80qoe+fRYuGYLxYVepvnaIRK9ePFV1fzuM1+
 64rqiF01LhX5QV2PwQ/zq5C4Kr5f/3S9lcbUxqK9xZ8nensH0jHnihH5f3obsgZH5bpElg2jre6nbj
 Tnbfj+2wyR8eWRgzfw46OAiWPvCJJhVrgBGDBEAgc0uGxGks8BnnllHf0ygwibLO4/rYEBt5Tw1fJ8
 3q6Cf7Nz2avtv/9mUNxehF33zq+nlK4KIwWwBfd1q+d3e4LzkUoMCjQYynigFMVDP6gVCRbyEIgYsy
 NGaHXNWULYz7vh1qLsVaH2phVuxhO7L/ZJCLtnEzAbDTdG/dNfvTaMSJSKftWopXYx3hwkYLrQQSwE
 SUGxRzPMDCwTf1q1t86lWUPbw8q7UcE/fRWaOMyc+TB7TDcwlVr0iHWt6dfX3VLO7FAdYL7d8w3J+g
 ksgthUMboxSTvaff7rf4DEBnJKlDOQLGPKRZdyxtCShZtOeNa+S2wl/DXOITaEnkFKIMCYTByer2ZZ
 QeGjQgDC7XYG1GjyVSkA5zMD7owmGKHUSS4QNQxB/AAMBFN5pcrCeQ1nQagg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the LPASS is not handled by the ADSP firmware, the WSA macro lies
in the LPASS core and audio power domains like the RX, TX and VA
macros, so attach and power them with lpass_macro_pds_init() like
the other macro drivers.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/codecs/lpass-wsa-macro.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/codecs/lpass-wsa-macro.c b/sound/soc/codecs/lpass-wsa-macro.c
index f9646d1c09dd..3a4decb478b8 100644
--- a/sound/soc/codecs/lpass-wsa-macro.c
+++ b/sound/soc/codecs/lpass-wsa-macro.c
@@ -419,6 +419,7 @@ struct wsa_macro {
 	struct clk *macro;
 	struct clk *dcodec;
 	struct clk *fsgen;
+	struct lpass_macro *pds;
 	struct clk_hw hw;
 };
 #define to_wsa_macro(_hw) container_of(_hw, struct wsa_macro, hw)
@@ -2767,6 +2768,14 @@ static int wsa_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(wsa->fsgen))
 		return dev_err_probe(dev, PTR_ERR(wsa->fsgen), "unable to get fsgen clock\n");
 
+	wsa->pds = lpass_macro_pds_init(dev);
+	if (IS_ERR(wsa->pds))
+		return PTR_ERR(wsa->pds);
+
+	ret = devm_add_action_or_reset(dev, lpass_macro_pds_exit_action, wsa->pds);
+	if (ret)
+		return ret;
+
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);

-- 
2.34.1

