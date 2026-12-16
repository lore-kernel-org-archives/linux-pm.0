Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415486;
	b=jwbdHcLhSTo0uf2fukBD147xn29LcoPbY7wWXxObM8eCyHFPTARm7R9ple4YKrVUnTbW
	 3EiVNUnoKTcWLZv9TxZQmUqyCBH0CU6iLZCQ6XVPN6mK2slUH5wnrFEE87Jnwgb25yNZ6
	 XH3mCS8ZLzCg8SMk1s9DYiRDmRbLFLwfEdDLkFZgT5gNbpHcE+67HIA/mYC/Sk4pr4a8m
	 w04CZ9tfRZKJx6xj2mQPTjTKZ0j9l7YitRbyZ23eoJpjUcWYO7p98nm2TORNZtolNADuM
	 Hb1LE8S/8pJWDFIEBhHF/5xJfMrnUJKvyfuD5y2pRDMuFrECoZJiyrMKrdw+ZstIW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415486;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=z29cU37/TI8pUhKyiEnDE63qYqu7sgdigWaT9zGeWlM=;
	b=U99+ba35NeMDE7dWR5pG48xnFqGpScilh+ZP1g0zZ6yWBvNf9AOG6hevzS/geONPiFse
	 EMVLeKjUo9QkKwYtWotRI1V+kCPxomuvxOic00K0IU3ma16JsjIhxz1ycxBvmmmzQCyts
	 JHcLfG6LaUa9JDGtJadrH0wq+8LP+JfeJhBLiAoLMqs1f04heeglo0pFEaIw1/tRllKEL
	 T9h1USDrwPSkecCLkPYyc8Zrobm2N1i+IQ4JAUJRB7dTnJgNKy4fGrLrNyZWmt0I4xvBi
	 wsL0lkBwDM+hyJvbnrhnbz0FXd727MxghE8qG38RmP0jLIKRK3pzuN2yPjyfK11uWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdTx+7PV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B1A606A331;
	Wed, 16 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdTx+7PV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001341F01566;
	Wed, 16 Dec 2026 10:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415485;
	bh=z29cU37/TI8pUhKyiEnDE63qYqu7sgdigWaT9zGeWlM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DdTx+7PVNUZZjhJN8fhLxuRljh7aSZC3VZxo4QM+wfkckbgbTao2tsVIizFlpUUO7
	 DbuspU8pkBC23HF28sZ8x/290qKiATtSHI3sudjxiliGnNW57o/oz8uzJ07oumo8NG
	 +2+fbAjjctkvB6daAIwm9W2gFqu+SCeS+QIiIxVIW26u660Qy4MXJyZNtAvnBfoSi3
	 lTW/GdPXPXczbJuV9Xz3JW2YdbWgw4VV37hdCNkhNbZZh6iPwAnSwr1VqsOhoQe99f
	 47c0AxyCTULN0+Q5zAC0sOWlCxvoNL7GhWhTi2/x50dko8mbQA0qoLqUfRitBnWQ5P
	 RfDQISAot846Q==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: power: qcom,rpmpd: document the
 Camano RPMh Power Domains
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-rpmhpd-v1-1-1bb34ea7914a@inferno0230.in>
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <20261214-camano-rpmhpd-v1-1-1bb34ea7914a@inferno0230.in>
Date: Wed, 16 Dec 2026 11:04:42 +0100
Message-Id: <179741548232.18224.11609616150603121007.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 07:22 +0000, Aditya Choudhury wrote:
> Document the RPMh Power Domains on the Camano (e.g. SM7550) SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/power/qcom,rpmpd.yaml | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
