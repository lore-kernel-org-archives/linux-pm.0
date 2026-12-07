Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678932;
	b=RfNmyYJiAjw8AmbXF+Pb6BZtSMcHrhLaToiXFvqYU6XW/lL3yWYC/Rf8Mg+bO+sjaT9H
	 DHWNrhMNXsrCC+NnVOY7OfJai1mOFRDReHUzt106LL/LtZVfiUqPCFbZZA4199GwXjKVh
	 b/e6klDB6GeND82FX3REw4New1c9PtYjIsvvJJyyHaC9DQqScoYGwoUis9uOJM0ENxbWy
	 90hXyeWg1P2co2k4tTHXyHSFXUWOrkip7To1jioIn2+I7dF6NMnicGr9GwuxBRtmRgE+a
	 T8XuTFkCa0RiOW2hj7TSqpHxqN7GdJPB7WLrpHXpEfsqEnnfbc7GgR7jePRxHfsnqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678932;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/pfDbkUxPM0ciXAFpcx+C9j6wKqwasJ4fzWACWmtc74=;
	b=Ej3htg4CImVa+ZAt6iEpKyZcMB9gD/OZdauA6MJc+M2MFC8YWWuSZI1s2203FsWVb/7P
	 sPykYcz+KnzGVUv4wyByTZd8QHZ/mJWqpD52ZG086w76FkyxTwyUimeHFqid52v0E+n7G
	 jmJbgspJHkWgE8qdRrO834LwuwqaUQFTSUXwBjTVmEbnHOx+tdOopk7WSC/miShNaKmXC
	 Qv0q9Rk4TRM44lczyDOYChFSkeKMPZW1vBSzxIubXDl493S7iL3LUFPie/ig+XxEwb96y
	 OCjnFCzcwkZ+Dz70YesB7go977qlIDy8Xmh2ss+TcNzNn019mrewStzgouy0YNrSmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atz4Y9ZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20693606A687;
	Mon,  7 Dec 2026 21:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atz4Y9ZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C18B1F00AC8;
	Mon,  7 Dec 2026 21:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678931;
	bh=/pfDbkUxPM0ciXAFpcx+C9j6wKqwasJ4fzWACWmtc74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Atz4Y9ZNfeekRnpunFdTt6pYMcpMDQr2wFEVMy6ZAMzf5fDH4Loq0vurwfu+E0ElG
	 V6ZqFJWm/bzGF7sdSkayS0Gp0hjxL6doawT0hjeE0WPY9ecYkO1RUqLx1mZi6sTxow
	 JDjDRpzsd2E5VoAU7tE7Ger82Jqd2IfcGDHF62DhY/42o96yqxMYMIayXPY6w7rzOF
	 YDCMdVi9DulaVak0kXGTzyAw8GME1uIpNxxi8sJHujb2AvQaWePUW/URs1+qPKnKBV
	 5ABJ8D/tAW/djbcke8WQH/uni6k2dh8f3MCG+RfTiydAHleoS3Hzvq43itt8cfrFuV
	 34vXSdMaPMjEQ==
Date: Mon, 7 Dec 2026 15:28:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christopher Hoover <ch@murgatroid.com>
Cc: Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-rockchip@lists.infradead.org, Zhang Rui <rui.zhang@intel.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Message-ID: <179667892941.3383528.10936235327451818338.robh@kernel.org>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-2-ch@murgatroid.com>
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
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>


On Sun, 29 Nov 2026 22:01:44 -0800, Christopher Hoover wrote:
> The RK3308 has a TSADC with two channels, compatible with the RK3328
> TSADC apart from the channel count.  It needs no GRF.
> 
> Add the rockchip,rk3308-tsadc compatible.
> 
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>
> ---
>  Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

