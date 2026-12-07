Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685548;
	b=FwUoLOfIQQbdJaytbf3W7eVEJXguBMlY40GczMQwy31DmpMhD/boHFbk3PYwAZy8ppQL
	 Eapbphk8W3HWsZ3E8FrLgt7EvSkYJKh4cvR4/cDMHhKtMsiMHgiFxunqCXoSB329+iUWM
	 V6RI7FdjywcKulj+jg0+DLIwrim87PolFJIrnWCzJKvhOW+SU80ZDcZRG/6P/+NzdqjtB
	 lDUmxvdIcwumFHVXq9BaMO0cp+CfXeXzdW3PipkTMRZYPRKpaOuZvNJSYcKD5U0GMBEBt
	 Il9dmXLKsG1Q7KFmW0f3xEOgKS4uzyFG+Op6hyOAg6ocWp3xo55pwcnqMW0Z9W9eyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6t9xqZT9T2cLbv/EwqOSTZVL1w3MdFH04AyJIW82Zqg=;
	b=VtSss7C3IJFhEJ+HPPD6nnp/dsv/lH9dnFevwYTkZ2MPg44ondSmKHwVMsvTTA6zYPYu
	 kiP3Eh1vShhZsb/aMLIOjXeifVZkOO54/PKBZlpT6YuwtjL2td6Y8mFc0Ke4GDtTTLigf
	 6YK6z2xp35sKes2iWOAakXkWCUEmSIs5b9ZdFTlnvmwe+kLQTlvsgnpVurNhPd++In0Kl
	 y5DDVUy26OlANAvvzE5+ap0qEUHFTijyKaX3O0eHTGPqh59oyGmrvanEeQI4uWHoVKc7D
	 iIOHB2jJ4z+AvWXR/z5yjFCO9N4jLqc5oIV2hc0fRj9yM2RzGJvMDapeMFeN33v5DlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMIc0ADn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9425606A33E;
	Mon,  7 Dec 2026 23:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMIc0ADn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2A81F00A04;
	Mon,  7 Dec 2026 23:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685548;
	bh=6t9xqZT9T2cLbv/EwqOSTZVL1w3MdFH04AyJIW82Zqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMIc0ADnBDRWCawaeIVWqDzC4ktRxL3J4ccjrFrYMhLV4VAN3O/bBIu8P81szfJiL
	 M/DtLT6IBaA1wgvkwIszg6y+G8qV5qev4rQc5QwmP77h+9FemUWXcPXvbxUsOBXIez
	 /I8IcWsCMKN8FyO3a8YJcFR0d3z1G8qMwBtCuA0rSbXCjSe8cEvnXYHSj7F/rFcqVE
	 28lxob3YkpEVHaHYi8RhetVgofAX8SKtB73KLIpQvBJrRALfLBhJXa6zWPPC674WsC
	 QPb+cfp9MYtSylfsvhC5lSCPOSD4l70YTICEC9W00KyWbl2mQuJSmZjBlt4+9vpMcD
	 vnGmvIDyk7g/Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Casey Connolly <casey.connolly@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Markus Rathgeb <maggu2810@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	Sebastian Reichel <sre@kernel.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	David Heidelberg <david@ixit.cz>
Cc: Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 00/12] Enable Qualcomm VBUS block on PMI8998 and PM660
Date: Mon,  7 Dec 2026 17:18:43 -0600
Message-ID: <179668553355.339392.11804742135834393216.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Sat, 21 Nov 2026 23:37:54 +0100, David Heidelberg wrote:
> Includes basic vbus regulator support for:
>  - SHIFT 6MQ
>  - Pixel 3 / 3a / 3 XL / 3a XL
>  - OnePlus 6 / 6T
>  - Xiaomi Poco F1
>  - LG G7 / V35
> 
> [...]

Applied, thanks!

[12/12] arm64: dts: qcom: sdm670-google: Enable vbus support
        commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
