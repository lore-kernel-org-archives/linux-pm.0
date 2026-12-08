Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752980;
	b=I+KVvKy3Mz9F7uPD2GW461sUykkQY6WLThsEpB1/n1PsavGHJk+b10kc6paoL17hKRJL
	 wkEX0Fnv/kk/QTTwQar0TuggiLIR50I6GMMtkgEaTepcpw6ZDdvK8jIrHF6/9QQZd/cS0
	 vAdyINn/QP5PGdhxF5+IbREB7wvd+U3qvyI7hh3LZqFMaWstcw663fc9bEoVmW5g+VbmN
	 ppYTvHEJxWoGQzN6RKkNd1KeHd3yMgZyTA+tPGsRvMVx6sPGDCuVDV5J9H8YjizuLX6+n
	 RkJPTE6GlSH+z0uk/x89lXnmZT2X6oeFedkv8a5QIJzpph4N4NFhXPGXm615Pk3qJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mOzec7Y/3G6ev9EE6Uifko6RDIeaHGs5wFu7q/+vY9s=;
	b=LnxNvuofmaeCb3m98/iit3dGXMblZ3vhqAuhYazgQQE06E6H589ogDpdVYE+8srKcdb+
	 xcOx1pXbSyaXbaAiDdOF9zE6MPhyJrsFY3wIcY1bptQcA/1Hk2MJrZCDfRPA6D75BPwRf
	 +M2CcShA9zsVf9rmR0B5gjNiQmhqw+lJdguqcsai8k/OfrMMnLfEr073fEAVDOQrst6kC
	 cK4U90w+hHDykSU3AqfkQQ3nr5hHGu9JqmVbbILah5XYc3AFk+Ndu8bHIaTV2735YZmTd
	 1yTX/o/j0tjRUBQ8ImjibhNKUZqH0qOmI/Ph+03K+BuLORBYL2S8j76w4dJs+Hok0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlxDHXo7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24691606A31D;
	Tue,  8 Dec 2026 18:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlxDHXo7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750261F00A07;
	Tue,  8 Dec 2026 18:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752979;
	bh=mOzec7Y/3G6ev9EE6Uifko6RDIeaHGs5wFu7q/+vY9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RlxDHXo7LZpV3k/RHINJbV8xDHyf7hdIORB0eyecisWXwRzmbD+cjaRCDcSwnL2Cr
	 bJqKct6yUtmKHJEteTap0werSgtSGeLaa7kP7RJJ4g3nzZ8cY9soW1OIaOdx0iSRwN
	 QZlrwX8GjjEkNGJC5akWJ3kkrmbeEfu+mKZ5+5vP2xSzNqFRhfGeN0KIo2aplPtafN
	 c4GLZ7N781xp4ffwq8fnBPt+QdtFJjvZ8pBcvYD4eZV3GnyIHIv8012eWzkLcxVeYS
	 MUdtriUaPQw61NT9O2+sfQSTkdcxY1IIUUSP7dW97NzMBatlCC4C39boNHznnurxeU
	 2tmX9gzce1xzQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	driver-core@lists.linux.dev,
	Geert Uytterhoeven <geert@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 19:02:55 +0100
Message-ID: <20261208180255.946475-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
X-Patch-Reply: applied
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue,  8 Dec 2026 14:18:28 +0100, Ulf Hansson wrote:
> [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
      commit: 1280931d6d85

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
