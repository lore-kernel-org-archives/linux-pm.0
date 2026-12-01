Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093992;
	b=TKpbxHMgjvAI2JocHUU3NdYJEb+BXWRlS6N5qJVqjKKzZIy6wASltQur7lXdX8C4eTtm
	 5WSUfl1tH93blCRx4gtjg4YvI+kwyWFoH89miwkU4MILDONraRzE5jJ1fvK7Qv3C5a/Cu
	 qbWtb68QMZNuCMy4AMtW5bO07Wro/zN4UuY31KZjCd/Fv+z3cahSFMJqxYnSX0MUIWmq+
	 WhzdujxlcDEjGTuc+Feoj5hsYnWgWssVG4dSCPgWWYorvLI4BQtdrl/ZhT3fAA9ly5uz+
	 oyRMg5a1H8kUviYv8J6+p2kwKY2u0pw9Nr5ykNUHdppkZn5OXSbfIeiWCpKE6wgh3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093992;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=izrVgqYfGE65ga3D4+p2utZWJlPYJi20Sd77uHTkRc4=;
	b=cN2Rs8ZoJr+ohcojAro3r+HqbZledXJZj1vAnaI7x1KqcV7RgPT/ujU8DOz275/gBX2Y
	 0enw1o0av7idrolVW2bwvMbHsnSZUU7zb1pHpYSFhqnYBlbTRvWG8GSgmBVsEb5PN7thh
	 m1TJfixZgReygMIVjYEeKsliCpSIyuj5F7423LEoYGb9jIrROHj/lyM3txFJPrqU3oKw9
	 r5VQYSvmpEBhSRwDAE36qEWIL6xvAVvYtqb3i1QhgU34arYu7AZmh+lXSoN7ISeAofWPG
	 H3ZaS3CUdI9ZB7TUV1dL8fZwWenNtmifUbbjkmpS7/F/Yw+gagyZt8VzK+MPKZx2ITg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGrsUCv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298CC606A320;
	Tue,  1 Dec 2026 02:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGrsUCv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5772E1F000C1;
	Tue,  1 Dec 2026 02:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093991;
	bh=izrVgqYfGE65ga3D4+p2utZWJlPYJi20Sd77uHTkRc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AGrsUCv8ez2tXdz8esE2xvZbo5kz/AFjMGVeLcnSuir4SjB/X2zF0QffnCQpaYU21
	 FGdaQaH/FVeexi+FI7x8TyPjBMEkBj8bZ4XqYR/7O/4I6olmieqkF/uYcfFjt9xyee
	 sOrB2hBSwPMK2zGGWXo3JKkMKRdVqPbBnmvrfXqYwkZhckzA9/oBkFSicRs7hbwABU
	 ziRVXYoz25jROobw9UfXTONU8qyOiInogU2soEf0Y/q8Oe+eSSn5lmoZ7fr5QnIrJG
	 r50hg/zW0xasTIiY+J+m8GnoGun2lr6Pn4RSl3fFQ8KcYl6RzfudwMO+B6Li3rOVmM
	 pS1yAU85HL1wg==
Date: Mon, 30 Nov 2026 20:59:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>, Ilia Lin <ilia.lin@kernel.org>,
	linux-clk@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH v2 2/2] dt-bindings: qcom: qcom,ids: Remove unneeded ID
 constants
Message-ID: <179609398882.4030078.9635891293903193359.robh@kernel.org>
References: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
 <20261123-qcom-socinfo-id-dt-bindings-v2-2-4504c1ce869a@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-qcom-socinfo-id-dt-bindings-v2-2-4504c1ce869a@oss.qualcomm.com>


On Mon, 23 Nov 2026 23:12:11 +0100, Krzysztof Kozlowski wrote:
> The IDs of newer Qualcomm SoCs, as reported by hardware or firmware, are
> currently used only in the socinfo.c driver.  There should not nbe and
> there is no in-tree DTS user of these, so none of these constants are
> really proper Devicetree ABI.  IDs of older SoCs were being used in DTS,
> thus that part matches the concept behind DT bindings.
> 
> Drivers have local copies of these defines, thus these can be dropped.
> This has no impact on in-tree ABI, but any outside users would be
> affected.
> 
> Note, that DT bindings do not allow qcom,msm-id ABI for anything newer
> than SM8250 or SM7225.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  include/dt-bindings/arm/qcom,ids.h | 91 +-------------------------------------
>  1 file changed, 1 insertion(+), 90 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

